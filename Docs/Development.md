# 服务端开发手册

[返回项目首页](../README.md) · [运行回归](Regression.md)

## 启动和目录

在仓库根目录打开 PowerShell 7，先按首页核对 SDK 和运行时。`dotnet --list-runtimes` 中应能找到 8.x 的 `Microsoft.NETCore.App` 和 `Microsoft.AspNetCore.App`。

```powershell
$client = (Resolve-Path 'bin/x64/Release/air_app').Path
dotnet run --project LocalGameServer.csproj -c Release -p:Platform=x64 -- "$client"
```

手动启动前请退出占用 8000、3010、843 的旧服务。启动成功后可在另一个终端运行 `Invoke-WebRequest http://127.0.0.1:8000/index.html` 检查首页。用 Ctrl+C 停止开发服务。仅验证业务时可以直接运行回归脚本。

| 内容 | 开发环境 | 一体目录 |
| --- | --- | --- |
| 客户端 | `bin/x64/Release/air_app` | `air_app` |
| 游戏表 | `bin/x64/Release/config` | `config` |
| 服务端 | `bin/x64/Release/net8.0`，以上述 x64 命令的构建输出为准 | `Server` |
| 主档与独立快照 | 当前执行程序目录下的 `data` | `Server/data` |
| 日志 | 执行程序目录下的 `data/diagnostics.log` | `Server/data/diagnostics.log` |

[Program.CreateServer](../Program.cs) 从传入的客户端目录向上找同级 `config`。传入桌面客户端时，开发程序仍使用自己目录中的存档。启动前确认 `index.html`、`game.swf` 和游戏表已就位。程序不会从空仓库生成美术资源。

## 六个阶段的代码入口

| 阶段 | 从这里开始 | 维护重点 |
| --- | --- | --- |
| 1 网络 | [Program](../Program.cs)、[Infrastructure/Network](../Infrastructure/Network) | [HTTP、策略服务和 Pomelo](ServerNetwork.md) 共用同一份游戏状态 |
| 2 路由 | [Handle](../GameState.Entry.cs)、[DispatchRequest](../GameState.Routing.cs) | [匹配顺序](RequestRouting.md)、访问检查、回滚与入档 |
| 3 服务 | [Services](../Services) | [配置、存档、货币、库存、奖励](GameServices.md) |
| 4 玩法 | [Modules](../Modules) | Shop 商城、Character 角色、Pets 宠物、Equipment 装备、Stages 副本、Quests 任务、Items 物品 |
| 5 面板 | [CombatPowerService](../Services/CombatPowerService.cs) | [人物和宠物分别计分](CombatPower.md)，重登后不重复叠加 |
| 6 验证 | [tests](../tests) | [业务、网络和存档副本回归](Regression.md) |

## 沿请求查找代码

以购买商品为例，在客户端脚本中找到路由后，用 Visual Studio 全局搜索或在仓库根目录执行以下命令。

```powershell
Get-ChildItem Modules/Shop -Recurse -Filter *.cs |
    Select-String -SimpleMatch 'scene.shopHandler.buyMall','BatchBuyMall','BuyMall('
```

1. [ShopModule.Register](../Modules/Shop/ShopModule.cs) 将 `scene.shopHandler.buyMall` 绑定到 `BuyMall`。若是共享的 `scene.shopHandler.buy`，先检查试炼商品和活动兑换的分流条件。
2. 对照 [FullMallContract](../Modules/Shop/FullMallContract.cs) 和运行时 `game.Config.Mall` 核对售价、开放期、资格与限购。对照 [入档响应](../GameState.Entry.cs) 中写入的 `localMall`，确认客户端看到相同的商品。
3. 追踪订单总量、赠品、容量、余额、扣款、发货和保存。失败时核对库存与余额均未改变。成功后核对 `give` 和重进入档的数据。
4. 运行 `pwsh -File tests/Run-Regression.ps1 -Group mall,modules,services`。若还涉及推送和客户端菜单，补跑网络检查及 AIR 实机操作。

## 新增或调整玩法

- 普通请求按客户端的完整路由名加入所属模块的 `Register`。例如现有注册语句 `routes.Add("scene.shopHandler.buyMall", BuyMall);`。新增模块还需在 [GameState](../GameState.cs) 创建实例，在 `RegisterModules` 注册。主项目显式包含根目录、Properties、Infrastructure/Network、Services 和 Modules 下的代码，新增目录时核对 [编译清单](../LocalGameServer.csproj)。
- 共享入口在匹配特定商品、道具或任务后直接返回回包。只有未接管时返回 `null` 继续派发。保留客户端的原始拼写、错误提示、字段类型及旧别名。
- 先核对 `CheckRouteAccess`、`Stages.CheckCopyAccess`、玩法解锁和资源加载。客户端保留原版菜单，隐藏未实现的入口与空菜单。实现并验证后才在 [LocalTopPolicy.as](../bin/x64/Release/air_app/out/scripts/localfix/LocalTopPolicy.as) 的 `READY` 单独开启对应项，核对任务跳转、菜单点击和服务端访问限制。
- 客户端改动使用 FFDec 导入对应 AS 脚本，先输出到临时 SWF。重新打开核对改动类，在 AIR 验证后再同步脚本及 `game.swf`。只改服务端时无需重编 SWF。

### 状态与结算约定

- `GameState.Handle` 在 `stateGate` 内保护当前请求。普通业务错误返回后会保留之前写入的状态，先做完校验再变更。异常路径恢复 `user`、`info`、档位、战斗和洗练预览，并尝试写回主档。HTTP 充值另有回滚路径，保存成功后依次推送 `onVIPUpgrade` 和 `onRecharge`。后者的 `total` 是 VIP 累计经验。
- 配置表按来源缓存。向存档或回包插入配置节点时先 `DeepClone()`。独立快照、主档分别做原子替换。旧档迁移要验证重复登录、切档往返和缺失字段。跨档货币详见 [AccountWallet](../AccountWallet.cs)。
- 关卡创建时由 [StageSessionGuard](../Modules/Stages/StageSessionGuard.cs) 记录归属，拾取与结束时再次核对。已拾取索引要从自动补发中排除。普通副本拒绝重复结算，灵宠试炼同场重试可返回原回执。通关后检查任务进度和领奖顺序。
- 装备、宠物或等级变更后按 [战力入口表](CombatPower.md) 更新相应对象和回包。调用方负责保存。不要在角色切换后继续使用上一个角色的 JSON 引用。

## 常见问题

| 现象 | 优先检查 |
| --- | --- |
| 服务立即退出 | 查看 `[local] startup failed`，确认端口、客户端路径、同级配置与存档可读性 |
| 客户端卡在加载界面 | 对照资源 URL 与 `air_app` 文件，再检查 843 策略、3010 握手和入档回包。网络组会主动请求一个不存在的 SWF 验证 404 |
| 操作失败或回档 | 按路由查 `[state] rolled back` 与 `rollback save failed`。保存整份 data 的备份，检查文件占用、写入权限和快照版本 |
| 配置修改后无变化 | 核对客户端同级配置的来源优先级，重启服务使配置缓存重新建立 |
| 自动检查通过但按钮异常 | 用实际 AIR 客户端重走入口，检查导入脚本、事件绑定、显示对象和对应资源版本 |

## 发布增量更新

先跑全量检查，再发布到独立目录。桌面版是 win-x64 自包含的分文件发布。

```powershell
pwsh -NoProfile -File tests/Run-Regression.ps1
if ($LASTEXITCODE) { throw '回归失败，请查看报告' }
dotnet publish LocalGameServer.csproj -c Release -p:Platform=x64 -r win-x64 --self-contained true -p:DebugType=None -o publish/server
```

1. 比对本次发布与上版运行文件的 SHA-256，框架升级时核对依赖和许可文件。不能用开发构建的 `runtimeconfig.json` 覆盖自包含版。
2. 在一体目录及其更新包归档中查找最高版本，按版本号递增命名 `更新包V主版.次版.修订号.zip`。只收录发生变化的运行文件，保留 `Server/`、`air_app/`、`config/` 相对路径。排除存档、日志、源码、符号、备份及测试目录。
3. 回读压缩包，逐项核对路径、文件数与哈希。增量包需要按版本顺序应用。重启后验证登录、关键变更和存档重载。
4. 用 `git diff --cached --check` 核对本次暂存范围。中文提交记录内容、原因与验证结果，报告提交号及更新包路径。
