# 属性与战力计算

[开发手册](Development.md) · [自动化回归指南](Regression.md)

每个 GameState 持有一份 [CombatPowerService](../Services/CombatPowerService.cs)。服务在构造时读取配置，只保留权重和职业系数。切档、回滚、装备变更后调用时重新读取当前角色，计算出的面板不跨请求复用。

## 入口选择

| 场景 | 调用 | 行为 |
| --- | --- | --- |
| 人物面板、成长任务 | Power.RoleAttributes(role) | 返回未取整的属性，含成长任务所需的 magRes |
| 战力查询、攻击力查询 | Power.Response() | 返回原协议的 p1、p2、power、fightPower、atkpoint、normalAtkpoint 和 localStrong |
| 副本、礼包条件 | Power.Refresh() | 返回双角色分数，按玩法取 Maximum 或 Player(1)、Player(2) |
| 装配、洗练、秘籍 | Power.Refresh().Attach(reply, player) | power 保留一号角色分数，fightPower 对应指定角色，默认一号 |
| 进入存档 | Power.Refresh(entered) | 写入角色战力，并把客户端未自行计入的翅膀激活、幻兽光环加成补到回包 |
| 宠物等级、潜能或装备变化 | Power.RefreshPet(pet) | 更新存档对象的成长、潜能和 fightPower，由外层保存 |
| 灵宠试炼 | Power.PetScore(pet) | 读取已更新的宠物本体和装备，计算分数，不修改对象 |
| 羽毛和魂魄提示 | Power.FeatherScore、Power.SoulScore | 使用同一份属性权重 |

Refresh 和 Response 会更新当前 info.power。刷新和存档都在请求锁内完成，战力服务本身不写文件。

## 计算规则

使用 PowerAttribute.json 第 1 行。字段缺失或无效时使用服务内的默认值，负权重按零处理。人物和宠物的数值分开汇总。更改权重后需重启服务端。

| 属性 | 默认权重 | 人物 | 宠物 |
| --- | ---: | --- | --- |
| 生命 hpMax | 1 | 是 | 是 |
| 法力 mpMax | 2 | 是 | 否 |
| 攻击 atk | 12 | 是 | 是 |
| 防御 phyDef | 40 | 是 | 是 |
| 命中 hit、韧性 toughness、守护 guardian | 4 | 是 | 是 |
| 闪避 dodge、暴击 critical、幸运 lucky | 6 | 是 | 是 |
| 回血 reHP | 180 | 是 | 是 |
| 回魔 reMP | 360 | 是 | 否 |

[人物](../Services/CombatPowerService.Role.cs) 汇总本体、等级成长、角色装备、器灵、已激活且穿戴的称号、时装套装、已装备秘籍、阵法、光环、翅膀、羽毛及幻兽光环。人物面板各项先按 floor(x + 0.5) 取整，再加权求和并乘 newPowerIndex 职业系数，缺省为 1。翅膀按原始编号去重，幻兽按所属角色及实体去重。带有 __localMaxBuildV1 标记且角色、记录和数据编号均匹配的旧存档，沿用穿戴翅膀自带属性等兼容规则。

[装备](../Services/CombatPowerService.Equipment.cs) 统一处理强化、重铸、宝石、注灵、萃取、灵符、时装等级、宝珠和套装。缺少 inlay 时仍计算重铸和时装等级。穿戴时使用持有角色的宝珠等级。重铸、宝石等来源保留各自的取整步骤。

[宠物](../Services/CombatPowerService.Pets.cs) 只应用等级成长和潜能相对上次记录的差额。装备与真灵特殊属性仅在求和时计入，封魂已体现在装备属性中。宠物法力为占位值，真灵小数保留到加权求和后再取整。宠物和人物最终分数均限制在 0 到 2147483647。

## 回归

在项目根目录执行。前三条使用临时角色。最后一条读取指定主存档及同级独立角色快照的副本，输出一号角色的面板、回包基础值和战力，并检查重复入档和宠物隔离。

```powershell
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --power
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --soul
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- --bag
dotnet run --project tests/StageChecks/StageChecks.csproj -c Release -- "存档目录/savegame.json" --audit
```

[战力专项测试](../tests/StageChecks/PowerChecks.cs) 固定当前配置下八个职业的 50 级基准，验证双角色、旧档兼容、宠物成长和潜能、真灵、无镶嵌字段装备、宝珠和数值边界。主动调整成长表或权重时需重新核算预期分数。
