# V486 客户端资源核对与单机版 V1.0.34

## V1.0.34 从 1.har 同步

共核对 46 个文件。42 个在更新前就与开发版、桌面版逐字节一致。补齐 `assets/ui/scene7_20261221_1.swf` 后有 43 个完全相同。以下三项需要保留单机适配。

- 从 `v4860ee.swf` 对照合并到 `game.swf`。进入玉虚宫时切换底栏的玄铸台和高级挑战，离开时恢复。保留按解锁情况排列的按钮、单机关卡详情、本地存档和商城。同步角色选择重置、背包布局、两位数品质读取与装备对比。旧人物资料面板继续使用旧版坐标。
- `gameresources_20261221_1.xml` 已切换新版 scene7。下表中四个模块仍缺新版文件，保留既有引用。
- 原版 `cg1_20261221_1.swf` 与 V1.0.32 合并工具使用的输入文件 SHA256 相同，继续加载 `cg1_20261221_1_local.swf`。

原版代码中，背包切换和两个旧面板的跳转按钮读取 `CommonConfig.refineStoneDayMaxNum` 做通关判断，实测配置值为 4。新版提示 1300 写的是通过麒麟崖，另一个字段 `newEquDungeonId` 为 81。本版沿用实际判断，未引入该提示。底栏切换由场景决定。灵装模型未改动，玄铸台仍为预览，未接入新版联网组队、灵装交易和未实现的活动。

隔离 AIR 验证覆盖场景 20 和 s81、底栏往返、新旧面板、切换条件、装备品质 10、玄铸台和高级挑战的切页与返回。未进行正式存档实战测试。

## 已接入的资源

V1.0.31 已从 new.har 导入 37 个资源。V1.0.32 对 new1.har 的 290 条 assets 请求逐项比对，284 条与本地相同，4 条未包含正文，2 条提供了缺失的新版配置和公共控件。另从 png 目录补齐 21 张 50×50 的玄虚装备图标。八个角色共 24 张图标均在 AIR 中逐张加载并核对配方。

- 玄铸台的打造页按角色显示装备图标、属性范围、材料图标以及持有和所需数量。当前仍是配方预览，未开放实际打造、强化、洗炼、继承和蕴玉操作。右上角可切回原锻造。
- 麒麟崖沿用 81 → 1097 两张地图。七星殿和隐藏首领房都指向 81。新增小怪掉落组 266 至 269 及武吉掉落组 1151，武吉帛基础掉率为 50%。同步任务 82「麒麟仙崖」与奖励 10081，原有通关记录按任务链恢复，需手动领奖。
- 游戏资源清单使用 material_20261221_1.swf 和 cg1_20261221_1_local.swf。单机配置以 20261214_1 为基础，合入 20261221_1 的麒麟崖、怪物技能、掉落和灵装相关表。保留原有主城、七星殿战斗资源、等级、背包容量和商城配置。原始 HAR 与存档均未改动。
- 客户端构建工具见 tools/ClientConfig/V486/zmair.as。用独立 AIR 工程运行，应用目录中的 old.swf 对应 cg1_20261214_1.swf，new.swf 对应 new1.har 提供的 cg1_20261221_1.swf。输出到应用存储目录。在 AIR 中重新解包并比对合并结果后再用于单机版。
- 已在临时存档验证前置、怪物掉落、首领房结算、任务奖励及重复领取限制。未进行完整的手动实战通关。

## 优先补抓

重新抓取时先打开开发者工具，在网络页停用缓存，重新打开游戏并进入相应页面，导出包含响应内容的 HAR。也可直接提供以下文件。无需账号、Cookie 或其他登录信息。

| 文件 | 现状及影响 |
| --- | --- |
| `assets/module/person_20261221_1.swf` | 未抓取其他人物资料面板。 沿用 `assets/module/person_20260817_1.swf`。 |
| `assets/module/collect_20261221_1.swf` | 未抓取收藏模块。 沿用 `assets/module/collect_20250616_1.swf`。 |
| `assets/module/holidayWelfare_20261221_1.swf` | 未抓取节日福利模块。 沿用 `assets/module/holidayWelfare_20261012_1.swf`。 |
| `assets/module/rechargeThank3_20261221_1.swf` | 未抓取充值活动模块。 旧版文件也缺失。 |

## 由本地配置引用的灵装资源

以下路径以 air_app 为根目录。装备图标已齐，表中 24 个模型路径来自 Resource.normal，当前打造预览不依赖它们。另缺 5 张材料及灵玉小图，原版新配置还引用了 assets/icon/prop/max/ 下的 101213001.png、101214001.png 和 101215001.png 三张大图。

| 物品 | 缺少的图标 | 缺少的模型 |
| --- | --- | --- |
| 玄虚灵甲 | 已有 | `assets/man/2001/armor10_1.swf` |
| 玄虚灵冠 | 已有 | `assets/man/2001/helmet10_1.swf` |
| 玄虚灵棒 | 已有 | `assets/man/2001/weapon10_1.swf` |
| 玄虚袈裟 | 已有 | `assets/man/2002/armor10_1.swf` |
| 玄虚僧帽 | 已有 | `assets/man/2002/helmet10_1.swf` |
| 玄虚禅杖 | 已有 | `assets/man/2002/weapon10_1.swf` |
| 玄虚灵袍 | 已有 | `assets/man/2003/armor10_1.swf` |
| 玄虚灵扣 | 已有 | `assets/man/2003/helmet10_1.swf` |
| 玄虚灵刃 | 已有 | `assets/man/2003/weapon10_1.swf` |
| 玄虚仙袍 | 已有 | `assets/man/2004/armor10_1.swf` |
| 玄虚冠帽 | 已有 | `assets/man/2004/helmet10_1.swf` |
| 玄虚灵枪 | 已有 | `assets/man/2004/weapon10_1.swf` |
| 玄虚铠 | 已有 | `assets/man/2005/armor10_1.swf` |
| 玄虚盔 | 已有 | `assets/man/2005/helmet10_1.swf` |
| 玄虚钉耙 | 已有 | `assets/man/2005/weapon10_1.swf` |
| 玄虚衫 | 已有 | `assets/man/2006/armor10_1.swf` |
| 玄虚箍 | 已有 | `assets/man/2006/helmet10_1.swf` |
| 玄虚铲 | 已有 | `assets/man/2006/weapon10_1.swf` |
| 玄虚锦衣 | 已有 | `assets/man/2007/armor10_1.swf` |
| 玄虚玉冠 | 已有 | `assets/man/2007/helmet10_1.swf` |
| 玄虚剑 | 已有 | `assets/man/2007/weapon10_1.swf` |
| 玄虚裳 | 已有 | `assets/man/2008/armor10_1.swf` |
| 玄虚发饰 | 已有 | `assets/man/2008/helmet10_1.swf` |
| 玄虚伞 | 已有 | `assets/man/2008/weapon10_1.swf` |
| 清玉石 | `assets/icon/prop/101005302.png` | — |
| 玄金石 | `assets/icon/prop/101005303.png` | — |
| 一阶培元玉 | `assets/icon/prop/101213001.png` | — |
| 一阶破玄玉 | `assets/icon/prop/101214001.png` | — |
| 一阶清灵玉 | `assets/icon/prop/101215001.png` | — |

## 原始新版配置中尚未取得的替换资源

这些文件只在相应的新配置下需要，当前单机版继续使用已有版本。

- 主城地图 assets/map/No_0-1_shengdan、No_0-3_shengdan 的 .tmx 和 .swf。
- 主城 NPC 目录 assets/man/2501、2502、2515、2516 下的 1_xuejing.swf。
- assets/man/19162 下的 skill_V486.swf、skill1_V486.swf。
- assets/man/19169 下的 1_V486.swf、skill_V486.swf、skill1_V486.swf、skill2_V486.swf。

## 旧清单中已经缺失的 42 项

新旧清单引用相同路径，按精确文件名比对未找到。部分属于未启用活动，部分可能由其他版本文件提供。本次四处更新的已测路径未依赖这些文件。此表不包含未抓到、未在配置中声明的动态请求。

- `assets/ui/fuui_20160905.swf`
- `assets/ui/shouui_20160905_1.swf`
- `assets/ui/qianshouui.swf`
- `assets/module/nextCopyNotice_20160905_1.swf`
- `assets/ui/luui_20160905.swf`
- `assets/module/signIn_20220124_1.swf`
- `assets/module/pet_20161031_1.swf`
- `assets/module/notice_20160905_1.swf`
- `assets/module/maze.swf`
- `assets/ui/yaoyuanui20160905_1.swf`
- `assets/module/smallHelp.swf`
- `assets/module/loginGift_20160905_1.swf`
- `assets/module/invitePlayer_20160905_1.swf`
- `assets/module/moreManBattle_20151013_1.swf`
- `assets/module/sailing.swf`
- `assets/ui/ui3011_20160905.swf`
- `assets/ui/searwar.swf`
- `assets/ui/ui4001_20160905_1.swf`
- `assets/ui/ui1013_20160905.swf`
- `assets/module/mazeTwo_20161109_1.swf`
- `assets/module/whacAMole_20160905_1.swf`
- `assets/module/newYearSign_20160425_1.swf`
- `assets/module/petPk_20160912_1.swf`
- `assets/ui/petbrawl_20261116.swf`
- `assets/module/hardCopy_20160905_1.swf`
- `assets/module/question_20160905_1.swf`
- `assets/module/groupForum_20160905_1.swf`
- `assets/module/integralActivity_20160905_1.swf`
- `assets/module/bless_20160905_1.swf`
- `assets/ui/team_20161107_1.swf`
- `assets/module/million.swf`
- `assets/module/petTrain.swf`
- `assets/module/pvpMatch_20261116_1.swf`
- `assets/module/double11Dog_20261109_1.swf`
- `assets/module/wardRobe_20261026_1.swf`
- `assets/module/footBall.swf`
- `assets/module/catchFishMonster.swf`
- `assets/module/petWar_20261116_1.swf`
- `assets/module/jieQiActivity_20261102_1.swf`
- `assets/module/rechargeSmall.swf`
- `assets/module/luckyWash.swf`
- `assets/module/petWarPve_20261123_1.swf`
