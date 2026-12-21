# 游戏请求路由

## 从客户端路由定位处理代码

PomeloServer 负责协议解码，调用 GameState.Handle。客户端仍使用原来的路由字符串、参数和回包字段。在服务端搜索完整路由名即可定位处理器。涉及多个模块的入口还需查看 GameState.Routing.cs 中的匹配顺序。

| 位置 | 职责 |
| --- | --- |
| GameState.Entry.cs | 功能和关卡访问检查、状态锁、异常回滚、最终回包修正 |
| GameState.Routing.cs | 按处理优先级分派请求，明确日常、成长、任务和入档的执行顺序 |
| 各模块的 TryHandle | 识别本模块请求和前置限制。未匹配返回 null，处理过的请求返回完整响应 |
| GameState.Dispatch.cs 的 DispatchBase | 昵称、心法、进度、剧情和基础路由表，最后保留原客户端的未匹配回包 |

## 匹配顺序

1. 时装显示、宠物淬灵和部分速通、关卡次数检查保留独立处理。关卡校验通过且仍需进本时继续分发。
2. 处理背包、灵宠试炼、礼包和成就。试炼商店共用普通购买入口，商品编号 24001 到 24024 优先交给试炼。成就和成长任务也会先按任务编号判断归属。
3. 成长模块采集消费前余额和通关前次数，日常模块检查副本会话。再按客户端模块匹配活动、商店、装配等操作。任何非空响应都会终止继续匹配，包括错误响应。
4. 对需要同步任务的基础请求，QuestRecovery.Prepare 记录原任务，DispatchBase 处理实际请求，QuestRecovery.Complete 只对成功的响应补充变化。切换存档后不会把旧档的任务增量发到新档。
5. 日常结算先于成长统计，最后重新按当前存档整理背包容量。请求结束后仍由外层完成运行状态保护和关卡结算。

入档单独执行 EnterWithModules。各模块的 OnEntry 按原回包写入顺序补齐字段，日常和成长统计之后再处理成就、礼包和试炼。PrepareEntryResponse 最后同步战力、商城和每日次数。

## 增加处理器

优先在所属模块的 TryHandle 中加入对应路由，新模块再注册到 TryFeatureRoute。共用路由需明确区分商品编号、任务编号或装备类型。只有未接管请求时才返回 null，扣款、发奖或拒绝后应直接返回结果。不要在处理器里递归转发给其他模块。关闭的玩法保持未注册。

## 回归

在仓库根目录执行，测试创建独立角色或使用存档副本。存档副本包括同级 independent-records 中的角色快照。

```powershell
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --routing
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --mall
dotnet run --project tests/NetworkChecks/NetworkChecks.csproj -c Release
```

路由回归覆盖入档字段、共享购买入口、任务分流、已关闭玩法、未知路由和重新载入。网络验证还可传入客户端目录与主存档路径，检查已有角色切换和充值推送。
