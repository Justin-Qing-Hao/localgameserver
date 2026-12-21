# 造梦西游 5 单机版开发入口

服务端使用 ASP.NET Core 8，沿用 AIR 客户端的 HTTP 资源地址和 Pomelo 游戏协议。客户端与配置位于 `bin/x64/Release` 下，客户端主文件为 `air_app/game.swf`。

## 第一次开发

Windows x64 上安装 .NET 10 SDK（编译 C# 14）、.NET 8 和 ASP.NET Core 8 x64 运行时，以及 PowerShell 7.2 或更新版本。以下命令均在仓库根目录执行。

```powershell
dotnet --list-sdks
dotnet --list-runtimes
dotnet build LocalGameServer.slnx -c Release -p:Platform=x64
pwsh -NoProfile -File tests/Run-Regression.ps1 -Quick
```

快速检查会自动构建并运行 9 组测试。去掉 `-Quick` 执行全部 22 组。测试使用临时存档和本机临时端口，桌面版无需关闭。测试日志和 `summary.json` 写入 `_analysis/regression` 下的本次报告目录。

## 选择开发任务

| 目标 | 入口 |
| --- | --- |
| 设计主城按钮、弹窗和图片皮肤 | [客户端界面编辑器](Docs/ClientUI.md) |
| 启动服务、定位请求、接入新玩法、发布更新包 | [开发手册](Docs/Development.md) |
| 选择测试组、使用存档副本、读失败报告、增加用例 | [自动化回归指南](Docs/Regression.md) |
| 查端口、握手、帧格式和充值推送 | [网络协议](Docs/ServerNetwork.md) |
| 查请求优先级、模块分发和入档顺序 | [请求路由](Docs/RequestRouting.md) |
| 查配置来源、跨档钱包、背包和奖励 | [共用服务](Docs/GameServices.md) |
| 查装备、角色、宠物的属性来源与取整 | [属性和战力](Docs/CombatPower.md) |

**保护存档**　构造 `GameState` 时会校正并可能写回已有角色。测试真实进度请用 [存档副本模式](Docs/Regression.md#检查现有角色)，保留 `savegame.json` 与同级 `independent-records`。提交范围和更新包规则见 [AGENTS.md](AGENTS.md)。
