# LocalGameServer 重构说明

> 本文保留早期重构记录，部分充值字段、路由位置和单文件发布步骤已过时。当前开发和发布请查阅 [项目首页](README.md)、[开发手册](Docs/Development.md) 和 [自动化回归指南](Docs/Regression.md)。

## 0.1 本地充值（模拟）——充值入口全部改走本地网页

客户端所有充值入口（`PlatformManager.goTopUp()` / `Unify.goTopUp()` / GM 面板）
在 AIR 运行时最终都走 `PlatformModelManager.PayMoney()` →
`ExternalInterface.call("openPay", …)`。原来 `index.html` 里没有 `openPay`，
所以本地版点「充值」没反应；非 AIR 分支则是跳 4399 支付网关。

现在改成：

| 层 | 改动 |
|---|---|
| `air_app/index.html` | 新增 `openPay()`：通知服务端打开本地充值页；失败回退 `window.open`。`openUrl()` 对 4399 支付 URL 也改走本地页，其余保持原样（不打开外网）。 |
| `RechargeService.cs`（新） | 账号钱包：`1 元 = 100 点券`，写入 `user.ticket`；校验 0 < 金额 ≤ 100000；充值后 `Save()` 并向所有在线客户端推送 `onRecharge`。同时维护每个 pomelo 连接的写锁。 |
| `RechargePage.cs`（新） | 自包含充值页（无外部依赖），`GET /recharge` 返回；每 2 秒轮询余额。 |
| `Program.cs` | 新增 `/recharge`、`/recharge/state`、`/recharge/pay`、`/recharge/open`；pomelo 连接注册/注销；帧写入加锁。 |
| `AccountWallet.cs`（新） | 修补切档丢钱问题：每个存档位都会存一份账号快照，切档时会把 `user` 整份覆盖，导致刚充的点券被旧存档顶掉。现在进角色时先取钱包、切完档再写回。 |

**账号共享**：点券记在 `user.ticket`（账号级），`AccountWallet` 保证 16 个存档位
共用同一份余额 —— 实测在 0/3/7 号存档间来回切换，余额始终一致。

**推送格式**（与客户端 `ServerPushMessageCmd` 对齐）：
路由 `onRecharge`，消息体 `{"remain": 当前点券, "total": 累计充值元}`，
客户端据此更新 `pointTicket`、弹「恭喜你充值成功」并刷新货币显示。

**部署形态**：原版是 35 MB 单文件自包含，这里保持同样形态：
`dotnet publish -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true`。
替换前已备份为 `zmxy5\server\LocalGameServer_before_recharge_<时间戳>.exe.bak`。

改了 `index.html` 必须重启游戏客户端（AIR 启动时加载）才会生效。

### 0.1.1 VIP 进度

VIP 由累计充值推导（`VipProgress.cs`）：**1 元 = 100 点 VIP 经验**，等级取 `VIP` 表里
`vipExp` 阈值不超过该经验的最高一级（0~8 级）。换算成充值额：

| 等级 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|
| 累计充值 | 50 元 | 100 元 | 200 元 | 500 元 | 1000 元 | 2000 元 | 5000 元 |

- 每次充值后重算 `info.vip = {level, exp}` 并落盘；
- 跨级时额外推送 `onVIPUpgrade {vip:{level,exp}}`，客户端 `initData` 立即刷新等级；
- `onRecharge {remain,total}` 里的 `total` 就是 VIP 经验，客户端 `setExp` 同步进度条；
- 充值页会显示 `Lv.N 经验/下一级阈值` 和进度条。

注意：`scene.localAdminHandler.apply` 这类后台改 VIP 的入口只在当前会话生效，
下次进入角色会按累计充值重新推导。

### 0.1.1.1 VIP 界面实时刷新（客户端补丁）

原客户端 `VipMediator` 只监听 `NF_START_BATTLE` / `CLOSE_MODULE`，所以充值后必须
关掉再打开 VIP 面板才会变。已给 `game.swf` 打了两处小补丁：

- `modules/vip/VipModule`：新增 `public refreshVip()`，内部调用
  `updateVip() / updateNextVip() / updateRedPoint()`；
- `modules/vip/VipMediator`：`createNameList` 增加 `UPDATE_MONEY`、`UPDATE_RECHARGE`，
  收到时调用 `viewer.refreshVip()`。

服务端配合调整推送顺序：**先推 `onVIPUpgrade`（换掉客户端 VIP 等级），再推
`onRecharge`（会触发 `UPDATE_MONEY` 重绘面板）**，否则面板刷新时读到的还是旧等级。

打补丁的方法：`_analysis/patch_vip_ui.py`（改 AS3 源码后用 FFDec `-importScript`
重新编译这两个类），备份为 `air_app/game.swf.before_vip_live.bak`；
`index.html` 的 `game.swf?v=` 已从 112 升到 113 以便客户端重新拉取。

### 0.1.4 首充奖励（只能一个存档领取）

客户端首充页签 `RechargeFirst` 从 entry 的 `info.rechargeActivity` 取状态：
`0` 未充值（显示「充值」）、`1` 可领取、`2` 已领取。服务端 `FirstRecharge.cs`：

- 活动 id 取 `Common` 表第 1 行的 `firstRecharge`（当前为 **1100008**）；
- 状态由账号累计充值推导，**领取标记 `user.firstRechargeClaimed` 记在账号上**，
  并由 `AccountWallet` 在切档时保留 —— 所以只有一个存档能领，其它存档打开即「已领取」；
- 领取路由：`scene.activityHandler.getRechargeActivityReward`；
- 奖励额取自 `config/FirstRecharge.json` 的 `ticket`（缺省 1000 点券）。

> 遗留：客户端页签上展示的奖励物品来自客户端 `RechargeActivity` 表，而该表是
> 自定义 AMF3 变体，现有 `repack_cg1.py` 解不开（文档里也标着"未完整解析"），
> 所以服务端发的是可配置的点券奖励，与客户端展示的图标可能不一致。

### 0.1.2 点券与 VIP 清零（2026-12-14 执行）

`_analysis/reset_wallet.py <data-dir> [--apply]` 把账号钱包与 VIP 归零，
覆盖 `savegame.json` 与 `independent-records/*.json` 全部存档位快照：

```
user.ticket / rechargeMoney / rechargeMoney2 / totalRechargeMoney  -> 0
info.ticket / info.pointTicket / p1.pointTicket / ...              -> 0
info.vip                                                          -> {level:0, exp:0}
```

只改数值型值，`{"subType":"ticket"}` 这类描述字段不受影响。执行前自动备份到
`data/reset-backup-<时间戳>/`。本次结果：1 个主存档 + 26 个存档位快照全部归零。

### 0.1.3 点券消费跨存档共享

消费和充值走同一条 `SetMoney("ticket", …)` → `user.ticket` 路径，
再由 `AccountWallet` 在切档时保留，因此任意存档消费都会同步扣除。
实测：50000 点券 → 在 0 号存档用点券进阶装备扣 500 → 切到 3 号存档仍为 49500，
切回 0 号存档同为 49500。

## 0. 第三轮：Local 模块全部上抽成 typed Contract（本轮）

23 个 `Local*` 模块全部改造成 **typed Contract**（`Handle(GameState s, ...)`，
不再走 `Field`/`Call` 反射），并按客户端的真实 handler 命名空间重命名：

| 原文件 | 新文件 | 服务的客户端 handler | 行数 |
|---|---|---|---:|
| `LocalDailyContract.cs` | `DailyHandler.cs` | `scene.dailyHandler` | 941 |
| `LocalBagCapacityContract.cs` | `RecordHandler.cs` | `scene.recordHandler` | 570 |
| `LocalCyclicTrialContract.cs` | `RebirthTowerHandler.cs` | `scene.rebirthTowerHandler` | 607 |
| `LocalDemonTowerContract.cs` | `DemonTowerHandler.cs` | `scene.demonTowerHandler` | 1133 |
| `LocalDailyFourContract.cs` | `DailyFourHandler.cs` | `scene.localDailyFourHandler` | 813 |
| `LocalGrowthContract.cs` | `LivenessHandler.cs` | `scene.livenessHandler` | 548 |
| `LocalAchievementContract.cs` | `AchievementHandler.cs` | `scene.questHandler` / `scene.rankHandler` | 864 |
| `LocalLevelGiftContract.cs` | `GiftHandler.cs` | `scene.giftHandler` | 600 |
| `LocalPetElfLotteryContract.cs` | `PetElfLotteryHandler.cs` | `scene.petHandler`（精灵抽奖） | 679 |
| `LocalPetTrialContract.cs` | `PetTrialHandler.cs` | `scene.petHandler`（灵宠试炼） | 1003 |
| `LocalStarMazeContract.cs` | `StarMazeHandler.cs` | `scene.localStarMazeHandler` | 1493 |
| `LocalFreeMazeContract.cs` | `FreeMazeHandler.cs` | `scene.localFreeMazeHandler` | 526 |
| `LocalHolidayContract.cs` | `HolidayHandler.cs` | `scene.localHolidayHandler` | 1005 |
| `LocalJumpContract.cs` | `JumpHandler.cs` | `scene.activityHandler`（跳跃） | 567 |
| `LocalThreeHitContract.cs` | `ThreeHitHandler.cs` | `scene.activityHandler`（消消乐） | 914 |
| `LocalStriveGifts.cs` | `StriveGiftHandler.cs` | `scene.activityHandler`（奋斗礼） | 506 |
| `LocalMonthCardContract.cs` | `MonthCardHandler.cs` | `scene.activityHandler`（月卡） | 426 |
| `LocalDouble11Contract.cs` | `Double11Handler.cs` | `scene.shopHandler`（双十一） | 356 |
| `LocalExchange.cs` | `ExchangeHandler.cs` | `scene.shopHandler`（兑换） | 389 |

四个不处理路由的辅助模块去掉 "Local/Contract" 前缀，按职责命名：

| 原文件 | 新文件 | 职责 |
|---|---|---|
| `LocalBlessingContract.cs` | `BlessingRewards.cs` | 祝福掉落 |
| `LocalMaxCollectionContract.cs` | `CollectionBonus.cs` | 收藏加成 |
| `LocalAutomaticWardrobe.cs` | `AutomaticWardrobe.cs` | 自动换装 |
| `LocalSnapshotWriter.cs` | `SnapshotWriter.cs` | 存档原子写入 |

效果：

| 指标 | 改造前 | 改造后 |
|---|---:|---:|
| 反射调用点（`Call`/`Field`/`Help`/`Info`） | 953 | **346**（-64%） |
| 源码总行数 | 38,889 | **37,840**（-1,049） |
| 死方法 | 17 | **0** |
| 残留 `BindingFlags` 常量 | 50 | **1**（仅 `GiftNicknameContract` 仍在用） |
| 编译 | 0 error / 125 warning | 0 error / **124 warning** |

再按客户端 handler 命名后，`scene.dailyHandler` 的处理就在 `DailyHandler.cs`，
`scene.localStarMazeHandler` 就在 `StarMazeHandler.cs`，找代码不用再靠猜。

验证方式与上一轮相同：从 `_analysis/backup_pre_typed/` 编一份改动前二进制，
与改动后二进制各自从同一份真实存档（228 KB / 11 个仙灵）启动，跑同一份 255 条路由，
剔除固有易变字段后 **246 条稳定路由零差异**。

## 1. 这次做了什么

`GameState.cs` 原来 **11362 行 / 393 个方法 / 438 个成员**，单文件无法定位。
本次把它按功能域拆开，并抽出第一个 typed Contract：

| 文件 | 行数 | 内容 |
|---|---:|---|
| `GameState.cs` | 237 | `partial` 头、嵌套类型、常量、字段、属性、构造函数 |
| `GameState.Wings.cs` | 555 | 翅膀 / 羽翼修复与归一化 |
| `GameState.Entry.cs` | 680 | `Handle` 入口、进存档、副本创建、掉落、客户端快照 |
| `GameState.Power.cs` | 364 | 战力、属性、职业、技能、宠物训练、道具使用 |
| `GameState.Equipment.cs` | 1113 | 装备强化/洗练/镶嵌、合成、阵型 |
| `GameState.WingHalo.cs` | 587 | 翅膀升级、光环 |
| `GameState.Forge.cs` | 1228 | 装备熔铸、重置、继承、消耗、角色配装 |
| `GameState.Shop.cs` | 112 | 商店、商城、货币 |
| `GameState.Fashion.cs` | 969 | 时装合成/继承/续期/回收 |
| `GameState.Character.cs` | 234 | 角色穿戴、称号 |
| `GameState.Pets.cs` | 512 | 灵宠穿戴、学习、进化、捕捉 |
| `GameState.Fairy.cs` | 36 | **仅剩 6 个转发方法**，实现已移入 `FairyContract` |
| `GameState.MagicWeapon.cs` | 360 | 法宝、符文、背包保底 |
| `GameState.Quest.cs` | 348 | 任务、每日任务 |
| `GameState.Json.cs` | 420 | JSON 读写辅助、错误对象 |
| `GameState.Factory.cs` | 1245 | 存档对象构造、归一化 |
| `GameState.Legacy.cs` | 854 | `*Before*` 兼容层 |
| `GameState.Dispatch.cs` | 1199 | 巨型路由 switch + `HandleCoreBeforeX` 钩子链 |
| `FairyContract.cs` | 498 | 仙灵全套逻辑（typed，无反射） |

拆分是**逐行搬运**，类被声明为 `internal sealed partial class GameState`，
编译器看到的仍是同一个类型，因此不可能改变行为。

## 2. Contract 抽取样板：FairyContract

`FairyContract` 演示了新的抽取方式，和现有 40 多个反射型 `*Contract` 的区别：

```csharp
// 旧式（现有 40 多个 contract）—— 每次访问都走反射
public static JsonObject Handle(object state, string route, JsonObject request)
{
    JsonObject info = (JsonObject)Field(state, "info");
    Call(state, "HandleCoreBeforeWardrobe", new object[2] { route, request });
}

// 新式（FairyContract）—— 编译期检查，零反射
internal static class FairyContract
{
    internal static JsonObject UpgradeFairy(GameState s, JsonObject payload)
    {
        JsonObject fairy = FindFairyFromPayload(s, payload);   // 同模块内直接静态调用
        if (!s.fairyCatalog.TryGetFeed(num, out FairyFeedDefinition feed))
            return GameState.Error(404, "...");
        s.SetMoney("spirit", ...);
        s.Save();
    }
}
```

规则：
- 实例方法 → `internal static T Name(GameState s, ...)`，调用处补 `s`
- 原本就是 `static` 的纯函数 → 不加 `s`
- 需要访问的 GameState 成员从 `private` 提到 `internal`
- GameState 里保留 6 个一行转发方法，路由 switch 与生命周期钩子完全不用改

抽取脚本：`_analysis/lift_fairy.py`（可改常量复用到其它功能域）。

## 3. 验证方式（可重复）

`_analysis/probe/` 下是一套 Pomelo 探针：

```
pomelo_probe.py   最小 Pomelo 客户端：握手 + 按固定顺序发 255 条路由 + 落盘响应
run_probe.py      起服务端 → 探针 → 停服务端；支持用指定存档做种子
gen_routes.py     根据分析结果生成路由清单（含 fairy 深层 payload）
```

对比方法：
1. 用 `_analysis/GameState.cs.orig` 单独编译一份**改动前**的二进制（`_analysis/build_baseline.py`）。
2. 两份二进制各自从**同一份存档副本**启动，跑同一份路由清单。
3. 同一份二进制跑两遍，差异项视为"固有易变字段"（时间戳、GUID、每日重置），排除后再比对。

结果：

| 场景 | 比对路由数 | 差异 |
|---|---:|---:|
| 全新存档（基线 vs 拆分后） | 238 | **0** |
| 全新存档（基线 vs FairyContract 后） | 238 | **0** |
| 真实存档 228 KB / 11 个仙灵（基线 vs 重构后） | 246 | **0** |

真实存档那轮里 fairy 路由走到了深层分支（升级成功并扣体力、进化材料不足、
训练属性非法、光环等级不足、重复激活 409），确认逻辑迁移无损。

编译：`0 error`，警告数 125 → 125（全部是原有的 CS8632 可空性注解，未新增）。

## 4. 运行目录约定（重要）

服务端有 7 处按 `存档路径\..\..\config\game-config\*.json` 找配置，
另有一处用 `AppContext.BaseDirectory\..\config\...`。因此**必须**按部署形态摆放：

```
<root>\air_app\...        （传给 exe 的参数）
<root>\config\game-config\...
<root>\server\LocalGameServer.exe
<root>\server\data\savegame.json
```

`_analysis\build_baseline.py` 会按这个形态把**改动前**的源码单独编到 `_run_base\server\`，
`_run\` 是当前构建的运行目录；两者都用 junction 指到真实的 `config` / `air_app`。

## 5. 可复现的转换流水线

`Local*` → typed handler 的改造全部由脚本完成，可重跑：

```
_analysis/rebuild_all.py        一键：恢复 → 转换 → 重命名 → 编译器驱动修正 → 删死代码
  ├─ restore.py                 从 backup_pre_typed 恢复改造前源码
  ├─ typedify.py                Field/Call/Help/Info 表达式重写（支持嵌套调用）
  ├─ batch_typedify.py          23 个模块的 旧类名 → 新类名 映射
  ├─ autowiden.py               按 CS0122 自动把用到的成员提到 internal（解析声明类型）
  ├─ autotype.py                按 CS1503 自动把状态参数从 object 推断成 GameState
  ├─ finish_fixes.py            CS0176 静态成员限定、object 局部变量改真实类型
  └─ delete_dead.py             删除不可达方法（当前 0 个）
```

改完必须跑 `_analysis/probe/` 的 A/B 回归（见第 3 节），不要只看编译通过。
`_analysis/backup_pre_typed/` 是改造前的完整快照，随时可回滚。

## 6. 建议的后续步骤

1. **剩余 346 个反射调用点**：`FullMallContract`、`MarketplaceSpecialGrant`、
   `CardHouseContract`、`CurrencyContract`、`VipGiftContract`、`WardrobeContract`、
   `ExtraRecords`、`ProgressConsistency`、`StoryPrototype` 等仍在用
   `Field(state, ...)` / `Call(state, ...)`，按同样的流水线再推一轮即可。
2. **`GameState.Dispatch.cs` 的 452 行 switch**：按 handler 前缀拆成
   `PetRequestContract` / `EquipRequestContract` / `ShopRequestContract`，
   未命中返回 `null` 向下传递。
3. **统一配置路径解析**：7 处重复、3 种写法，应集中到 `ConfigFiles`。
4. **`HandleLocalEntityRoute` 的静默 200 兜底**：未知路由返回
   `{"code":200}` 会让客户端"假成功"，建议改成显式 404 便于排查。
