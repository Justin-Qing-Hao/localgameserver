# 自动化回归指南

[项目首页](../README.md) · [开发手册](Development.md) · [运行脚本](../tests/Run-Regression.ps1) · [业务分组清单](../tests/StageChecks/Program.cs)

## 怎么运行

在仓库根目录使用 PowerShell 7.2 或更新版本。脚本自动编译两个测试项目及其引用的服务端，按组运行并汇总结果。无需预先启动游戏。

```powershell
# 日常修改后跑 9 组核心检查
pwsh -NoProfile -File tests/Run-Regression.ps1 -Quick

# 提交前跑全部 22 组
pwsh -NoProfile -File tests/Run-Regression.ps1

# 只排查战力、背包和网络，单组最多 240 秒
pwsh -NoProfile -File tests/Run-Regression.ps1 -Group power,bag,network -TimeoutSeconds 240
```

`-Quick` 与 `-Group` 只能选一个。组名用逗号隔开。默认单组超时 180 秒，每个构建步骤最多 300 秒。脚本路径可以写成绝对路径，从其他目录运行。默认读取仓库下 `bin/x64/Release/air_app` 和同级 `config`。

## 检查现有角色

默认测试自动创建临时角色。指定 `-SavePath` 时，选定组照常运行，随后增加 `audit-copy` 和 `network-copy`。如只需核对指定版本的客户端和配置，可单独传 `-ClientRoot`。

```powershell
$game = Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) '造梦西游5单机版'
pwsh -NoProfile -File tests/Run-Regression.ps1 -Group sessions,network `
    -ClientRoot "$game/air_app" -SavePath "$game/Server/data/savegame.json"
```

- 上例执行 4 组。去掉 `-Group sessions,network` 可执行全部 24 组。测试运行本仓库的服务端代码，`-ClientRoot` 只选择资源和配置。
- 使用第一档已有角色的存档，保留同级 `independent-records/slot-*.json`。建议在游戏未切档、未写入时取一套完整副本。主档与各个独立快照是分别复制的。
- [SaveFixture](../tests/SaveFixture.cs) 把文件复制到每组独立的临时目录。入档、保存、切换、充值都在临时目录进行。充值用例要求账户还可以充 1 元。若使用自定义商城或其他版本配置，固定的商品、等级和战力预期也可能与之不同。
- `audit-copy` 检查第一档的角色面板、重复入档、宠物和人物计分隔离。`network-copy` 通过真实本机 HTTP/TCP 登录第一档，必要时再切回原活动档，检查充值及双推送。
- `StageChecks` 保留直接传入存档的旧用法，例如 `dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- "目录/savegame.json" --audit`。仅 `--list` 中 `AcceptsSave=true` 的组接受此参数。部分专项用例需要指定职业、宠物或进度，日常回归使用自动准备的角色即可。

## 覆盖范围

| 分组 | 快速 | 核心断言 |
| --- | :---: | --- |
| `services` | ✓ | 配置来源、跨堆叠扣除、赠品、大额灵魂、切档、损坏主档、快照版本与写入失败回滚 |
| `routing` | ✓ | 入档字段、共享协议分流、已关闭功能、旧路由兼容 |
| `modules` | ✓ | [52 条回包基准](../tests/StageChecks/ModuleResponses.txt)、协议别名、兑换与满包拒付 |
| `power` | ✓ | 八职业 50 级基准、双角色、装备、宠物独立计分与数值边界 |
| `stage` | ✓ | 48 种职业与掉落组合、隐藏路线、连续通关、任务、日常副本、翻牌与再次速通费用 |
| `mall` | ✓ | 商品上下架、价格、限购周期、发货与重载 |
| `bag` | ✓ | 衣柜、战斗药水、场景增益、批量出售、宠物蛋、装备、培养、升星和真灵 |
| `sessions` | ✓ | 切档清除战斗和洗练预览，拒绝旧会话拾取、结算和重复领奖 |
| `network` | ✓ | HTTP、SWF 内容、策略、拆包粘包、心跳、登录、无效金额、VIP 和点券推送、跨档及关闭 |
| `trial` | | 神兽森林与丹熏山次数、批量购买、试炼结算重发、试炼商店周限购 |
| `secret` | | 秘籍激活、升级、装配上限、重载与战力 |
| `titles` | | 称号激活、升级、材料和穿戴 |
| `spirit` | | 器灵进阶 |
| `wing` | | 翅膀、羽毛和时装套装 |
| `formation` | | 阵旗、阵眼和洗练 |
| `tower` | | 镇妖塔禁入、51 种灵符的商城定价、镶嵌和洗练 |
| `halo` | | 光环激活、培养和皮肤 |
| `fairy` | | 幻兽培养上限、喂养与光环 |
| `soul` | | 魂魄洗练、装备封魂与卸下 |
| `petbonus` | | 旧档奥义迁移、宠物装备宝石和注灵加成 |
| `forget` | | 去灵花只消耗一次，保留其他潜能 |
| `audit` | | 入档面板、重复登录和宠物属性隔离 |

## 失败后怎么查

脚本开头打印报告目录 `_analysis/regression/时间-进程号`。其中 `summary.json` 包含开始时间、耗时、通过数、失败数、脚本错误 `Error` 和分组明细 `Results`。每组日志记录标准输出和错误输出。查阅最近一次结果可运行以下命令。

```powershell
$dir = Get-ChildItem _analysis/regression -Directory | Sort-Object Name -Descending | Select-Object -First 1
$result = Get-Content (Join-Path $dir.FullName 'summary.json') -Raw | ConvertFrom-Json
$result | Select-Object Passed,Failed,Seconds,Error
$result.Results | Where-Object ExitCode -ne 0 | ForEach-Object { Get-Content -LiteralPath $_.Log -Tail 30 }
```

- 脚本退出码 0 表示所选用例全部通过。某组失败后继续跑其余组，最后返回 1。组内退出码 124 表示超时。构建或参数检查失败时，先看 `Error` 和 `build-*.log`，此时可能没有执行任何测试。
- 正常退出和捕获异常时清理临时存档。强制超时终止时可能留下以 `zm5-stage-`、`zm5-network-` 开头的系统临时目录。诊断日志可能写入测试输出目录的 `data`，其中包含故意模拟的异常。
- 预期拒绝的操作要检查错误原因和余额、库存、次数。网络组主动验证 404、405 和非法支付。单看日志中的拒绝消息不能判断测试成败。
- 接入自动化流水线时执行全量命令并检查 `$LASTEXITCODE`。保留当次报告作为构建产物，提交 Git 和制作游戏更新包时都排除它。

## 增加用例

1. 在 `tests/StageChecks` 对应的 `*Checks.cs` 中增加 `StageChecks` 实例方法。每组创建独立进程，组内顺序执行。可在 [Fixtures.cs](../tests/StageChecks/Fixtures.cs) 构造最小前置条件，避免读取开发者自己的档位。
2. 经 `Call` 发起请求。默认断言成功，预期拒绝时传 `success: false`，同时核对数据没有改变。涉及持久化时重新执行 `game = new GameState(path, cfg)` 并 `Enter()`。随机奖励核对候选集合、数量和最终背包差值。
3. 在 `Program.cs` 的 `Cases` 中增加一行，例如 `new("sample", "示例检查", c => c.TestSample()),`。常用组设置 `Quick: true`。脚本从 `--list` 自动读取，无需复制另一份业务清单。按需更新本页。
4. 变动协议时先核对 AS 读取的字段和原回包，再逐条维护 `ModuleResponses.txt`。涉及推送、分帧或 HTTP 时在 [NetworkChecks](../tests/NetworkChecks/NetworkChecks.cs) 中增加真实连接断言。
5. 先单跑新组，再跑全量。涉及 AIR 界面、键盘、动画、战斗模型或资源替换时，还要手动验证点击、进本、结算和重新登录。网络检查读取 SWF 字节，不执行 Flash 脚本。
