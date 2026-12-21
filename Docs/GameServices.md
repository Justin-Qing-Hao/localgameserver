# 服务端共用服务

[开发手册](Development.md) · [自动化回归指南](Regression.md)

每个 GameState 创建一组服务。HTTP 充值和游戏连接使用同一实例、同一把 stateGate 锁。切档和错误回滚都会替换 user 或 info，服务按操作读取当前对象，避免继续修改上一份存档。

| 入口 | 职责 |
| --- | --- |
| Config | 按配置来源和表名缓存，区分原表和商城运行时视图 |
| Storage | 加载主档，校正并保存进度，读写独立存档快照 |
| Wallet | 余额查询、增加、扣除和客户端字段同步 |
| Inventory | 跨堆叠统计与扣除，实体入包，商城订单容量检查 |
| Rewards | 发放掉落、商品和赠品，生成客户端 give |
| Power | [汇总人物和宠物属性、计算战力并同步回包](CombatPower.md) |

## 配置来源

Program 从 air_app 的同级目录定位 config，独立存档和测试数据可以放在其他位置。Server 优先根目录，按 ConfigFiles 兼容 game-config、game-config.zip 和客户端表。Game 优先解包后的 game-config，Client 专用表从 ConfigFiles.ClientFolder 读取。保留专用 Catalog 的逐行解析和旧表容错。

Config.Mall 在游戏实例内按需创建，基于原表副本添加灵符、鹤之翼和限时规则。配置对象只读，给存档或回包赋值时先 DeepClone。磁盘上的改动在重启服务后加载。

## 存档与余额

主档沿用 savegame.json，独立角色沿用 independent-records 中的版本 2 快照。只有缺少主文件时才创建空账户。已有文件无法读取、JSON 无效或缺少 user、info 时停止加载并保留原文件。先检查 diagnostics.log、文件占用和备份。

保存时依次校正背包容量、成就、任务和主线进度，再写入同目录临时文件，完成后替换目标文件。原子替换以单个文件为单位。切档先读取目标快照，保存离开的角色，再恢复目标。新角色剧情初始化完成后恢复 AccountWallet，保留点券、元宝、灵魂、宝券、光环货币与充值状态。背包、试炼石和灵玉按角色独立保存。

新增扣款使用 Wallet.TrySpend，余额不足返回 false。增加货币使用 Wallet.Credit。灵魂的实际余额从 Wallet.Spirit 读取，上限为 Flash 可精确表示的 2^53−1。旧接口 GetMoney 和 SetMoney 对大额灵魂采用差额计算，不能用于读取展示值。

## 订单和发奖

在请求锁内先校验资格、限购、数量、余额和背包容量。整单计算商品与赠品，已存在的堆叠不重复占格。扣除道具前检查总量，扣完的堆叠移出背包。商城按件生成装备等独立实体，时光商店沿用精简回包。经验由角色升级逻辑处理，日常积分和速通能量仍由对应玩法维护。

奖励服务不主动保存。处理器完成扣费、发奖和进度修改后调用 Save。发生异常时由 GameState.Handle 回滚。HTTP 充值单独保留操作前的数据，保存成功后依次推送 VIP 和点券变化。

## 回归测试

在仓库根目录运行以下命令。网络检查使用临时目录，可以额外传入客户端目录和存档路径测试现有角色副本。

```powershell
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --services
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --routing
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --mall
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --bag
dotnet run --project tests/NetworkChecks/NetworkChecks.csproj -c Release
```

服务测试覆盖配置隔离、跨堆叠扣除、商品赠品、货币镜像、大额灵魂、两个独立角色往返切换、重载、损坏文件和写入中断。Windows 下还会模拟存档文件被占用，验证充值失败回滚。
