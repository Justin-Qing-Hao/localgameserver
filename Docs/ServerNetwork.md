# 服务端网络层

[开发手册](Development.md) · [自动化回归指南](Regression.md)

## 启动和目录

入口为 Program.CreateServer。ASP.NET Core 8 管理 HTTP 和两个 TCP 后台服务。服务只监听回环地址，保留启动器检查的 /index.html。端口占用导致启动失败时，查看 Server/data/diagnostics.log。

保持 air_app、Server、config 同级。第一个命令行参数可指定客户端目录，默认取程序目录上一级的 air_app。存档放在 Server/data/savegame.json。技能、剧情和其他模块统一使用客户端同级的 config，详见 [游戏服务](GameServices.md)。

## 请求如何到达业务层

| 端口 | 实现 | 兼容要求 |
| --- | --- | --- |
| HTTP 8000 | GameHttp | 首页、SWF、调试图片、活动占位和本地充值，缺失的资源返回 404 |
| TCP 843 | FlashPolicyServer | 回传以空字节结尾的套接字策略 |
| TCP 3010 | PomeloServer、PomeloCodec | 握手、60 秒心跳、应答和推送 |

Pomelo 帧包含 1 字节类型和 3 字节大端长度，消息内的请求编号使用 7 位变长编码。GameState.Handle 负责分发、加锁和回滚。编号为 0 的通知不回普通响应。剧情事件先推送再回包。充值推送、剧情和普通响应共用连接的写锁。

HTTP 充值和 TCP 业务必须共用同一个 GameState，防止钱包不一致或存档互相覆盖。仅 POST /recharge/pay 进行模拟充值。

## 验证与发布

在仓库根目录执行。项目使用 C# 14，开发机需支持该版本的 SDK 和 ASP.NET Core 8 运行时。

```powershell
dotnet build LocalGameServer.csproj -c Release -p:Platform=x64
dotnet run --project tests/NetworkChecks/NetworkChecks.csproj -c Release
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --mall
dotnet publish LocalGameServer.csproj -c Release -p:Platform=x64 -r win-x64 --self-contained true -p:DebugType=None -o publish/server
```

NetworkChecks 使用临时端口，默认创建测试角色，覆盖资源、策略、握手、入档、充值、推送和关闭。可传入客户端目录和存档文件路径，仅向临时副本写入。测试程序可放在任意目录，传入的客户端目录决定配置来源。

桌面版使用 win-x64 自包含发布目录。增量包应对比上次发布的哈希，保留 Server 下的相对路径和必要的许可文件。开发构建的 runtimeconfig.json 依赖系统运行时，不能覆盖桌面自包含版本。框架升级时需重新发布并验证运行时文件。
