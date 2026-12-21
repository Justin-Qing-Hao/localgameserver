# 游戏请求路由

[开发手册](Development.md) · [自动化回归指南](Regression.md)

## 从客户端路由定位处理代码

PomeloServer 负责协议解码，调用 GameState.Handle。客户端仍使用原来的路由字符串、参数和回包字段。在服务端搜索完整路由名即可定位处理器。涉及多个模块的入口还需查看 GameState.Routing.cs 中的匹配顺序。

| 位置 | 职责 |
| --- | --- |
| GameState.Entry.cs | 功能和关卡访问检查、状态锁、异常回滚、最终回包修正 |
| GameState.Routing.cs | 按处理优先级分派请求，明确日常、成长、任务和入档的执行顺序 |
| Modules 下各模块的 Register | 将客户端完整路由绑定到本模块处理器 |
| TryFeatureRoute 与各模块的 TryHandle | 根据商品编号、任务编号和装备类型分流共享入口 |
| GameState.Dispatch.cs 的 DispatchBase | 查找已注册处理器，处理存档和系统请求，最后保留原客户端的兼容回包 |

## 模块目录

GameState 创建共用服务和各玩法模块，RegisterModules 在每个实例中执行一次。普通路由使用完整名称区分大小写，重复注册会在构造时失败。下表只统计 Register 中的 177 条路由。独立预检、活动分流和系统请求另行处理。

| 模块入口 | 注册数 | 业务范围 |
| --- | ---: | --- |
| [ShopModule](../Modules/Shop/ShopModule.cs) | 7 | 货架、单笔和批量购买、特殊商店与兑换 |
| [CharacterModule](../Modules/Character/CharacterModule.cs) | 15 | 人物战力、职业、称号、心法、技能和键位 |
| [PetModule](../Modules/Pets/PetModule.cs) | 35 | 宠物、坐骑、真灵、灵宠试炼与幻兽 |
| [EquipmentModule](../Modules/Equipment/EquipmentModule.cs) | 92 | 穿戴、锻造、时装、翅膀、阵法、法宝和灵符 |
| [StageModule](../Modules/Stages/StageModule.cs) | 12 | 副本准入、购买次数、掉落、速通、翻牌与结算 |
| [ItemModule](../Modules/Items/ItemModule.cs) | 9 | 使用、出售、合成、分解和特殊物品发放 |
| [QuestModule](../Modules/Quests/QuestModule.cs) | 7 | 接取、完成、进度恢复、成就和日常奖励 |

模块按请求读取当前角色。切档和异常回滚会替换 user、info，不能把旧角色的背包缓存在模块字段中。配置、存档、余额、背包和奖励使用[共用服务](GameServices.md)。GameState 仍负责角色初始化、跨模块状态和入档回包。活动、剧情和日常结算等跨模块流程继续由原处理器协作完成。

## 匹配顺序

1. 时装显示、宠物淬灵和部分速通、关卡次数检查保留独立处理。关卡校验通过且仍需进本时继续分发。
2. 处理背包、灵宠试炼、礼包和成就。试炼商店共用普通购买入口，商品编号 24001 到 24024 优先交给试炼。成就和成长任务也会先按任务编号判断归属。
3. 成长模块采集消费前余额和通关前次数，日常模块检查副本会话。再按客户端模块匹配活动、商店、装配等操作。任何非空响应都会终止继续匹配，包括错误响应。
4. 对需要同步任务的基础请求，QuestRecovery.Prepare 记录原任务，DispatchBase 处理实际请求，QuestRecovery.Complete 只对成功的响应补充变化。切换存档后不会把旧档的任务增量发到新档。
5. 日常结算先于成长统计，最后重新按当前存档整理背包容量。请求结束后仍由外层完成运行状态保护和关卡结算。

入档单独执行 EnterWithModules。各模块的 OnEntry 按原回包写入顺序补齐字段，日常和成长统计之后再处理成就、礼包和试炼。PrepareEntryResponse 最后同步战力、商城和每日次数。

## 增加处理器

1. 普通请求在所属模块的 Register 中通过 routes.Add 注册。旧协议别名可以指向同一方法。新模块需在 GameState 构造函数创建实例，并在 RegisterModules 注册。
2. 共享入口按原优先级分流。试炼和活动商品先于普通商城。真灵穿脱按 type 识别，普通宠物装备继续走注册表。只有未接管请求时才返回 null，扣款、发奖或拒绝后直接返回结果。
3. 真灵、阵法和灵符装配通过 ApplyEquipmentChange 保留原失败提示。RuntimeStateGuard 负责异常时恢复活动存档索引、副本和待确认洗练，成功入档时清空临时状态。创建副本期间的怪物规则只存放在当前 StageModule，退出创建流程时清空。
4. 检查功能访问限制与入档字段。需要持久化的操作完成校验、扣费和发奖后再保存。新增玩法还需单独验证客户端入口。关闭的玩法继续保留访问限制。

## 回归

在仓库根目录执行，测试创建独立角色或使用存档副本。存档副本包括同级 independent-records 中的角色快照。

```powershell
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --routing
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --modules
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --mall
dotnet run --project tests/NetworkChecks/NetworkChecks.csproj -c Release
```

路由回归覆盖入档字段、共享购买入口、任务分流、已关闭玩法、未知路由和重新载入。网络验证还可传入客户端目录与主存档路径，检查已有角色切换和充值推送。

模块测试将 52 个请求的状态码、提示及顶层字段与 [ModuleResponses.txt](../tests/StageChecks/ModuleResponses.txt) 逐行比较。测试包含旧协议别名和预期失败的请求，另校验仙魄及乾金玉兑换、满包拒绝扣款和存档重载。调整客户端协议时先核对差异，再更新对应的预期行。
