# V486 客户端资源核对与单机版 V1.0.31

## 本次更新范围

以 new.har 的资源正文、20261221_1 资源清单和本地目录为准。220 项游戏资源中，173 项与本地一致，37 项带有可用的更新内容，10 项没有正文。已将 37 个文件写入 air_app/assets，并生成单机版清单。未用空响应覆盖本地文件。

- 底栏切换到玄铸台和新版高级挑战。原锻造及精英、噩梦仍可从新界面切回。绝煞、浩劫按截图显示“后续版本开启”。
- 玄铸台按 1P 角色展示玄虚系列打造配方、属性范围及背包材料数。五个标签可浏览，涉及扣费、强化、打造、洗炼、继承及蕴玉的数据写入尚未实现。背包可切换查看灵装栏。点击昵称可改名。
- 麒麟崖使用 81 → 1097 两张地图。通关七星殿后可进入，首领房胜利计入第 81 关。配置来自 cg1_20261214_1 的 Dungeon 表，服务端将首领房前置也设为 80，防止绕过七星殿。现有两关的 dropId 都为 -1，未取得正式掉落组，不能根据 showItemIds 认定概率、数量和经验。
- AIR 隔离测试覆盖地图与动画加载、角色资源解包、新旧界面切换、配方与材料、背包切换。临时存档回归覆盖入场门槛、失败、首领结算和重载。未完成玩家实战通关验证。

## 优先补抓

重新抓取时先打开开发者工具，在网络页停用缓存，重新打开游戏并进入相应页面，导出包含响应内容的 HAR。也可直接提供以下文件。无需账号、Cookie 或其他登录信息。

| 文件 | 现状及影响 |
| --- | --- |
| `v4860ee.swf` | HAR 无正文。缺新版灵装操作、界面和副本逻辑参考，保留已修改的单机 game.swf。 |
| `assets/data/cg1_20261221_1.swf` | 缺新版配置，需核对麒麟崖掉落、技能与灵装规则。 沿用 `assets/data/cg1_20261214_1.swf`。 |
| `assets/ui/scene7_20261221_1.swf` | 缺新版玉虚宫场景，现有场景已有第 81 关入口。 沿用 `assets/ui/scene7_20261214_1.swf`。 |
| `assets/module/material_20261221_1.swf` | 缺新版公共控件，已使用原有装备格。 沿用 `assets/module/material_20261214_1.swf`。 |
| `assets/module/person_20261221_1.swf` | 未抓取其他人物资料面板。 沿用 `assets/module/person_20260817_1.swf`。 |
| `assets/module/collect_20261221_1.swf` | 未抓取收藏模块。 沿用 `assets/module/collect_20250616_1.swf`。 |
| `assets/module/holidayWelfare_20261221_1.swf` | 未抓取节日福利模块。 沿用 `assets/module/holidayWelfare_20261012_1.swf`。 |
| `assets/module/rechargeThank3_20261221_1.swf` | 未抓取充值活动模块。 旧版文件也缺失。 |

## 由本地配置引用的灵装资源

以下路径以 air_app 为根目录，按 Equipment、Prop、Resource 和 Equ2Refine 的引用逐项比对。缺少模型路径不代表每个模型一定会在当前预览中加载。只有第一名角色的三张玄虚图标和翠虚石图标已在本次 HAR 中取得。

| 物品 | 缺少的图标 | 缺少的模型 |
| --- | --- | --- |
| 玄虚灵甲 | 已有 | `assets/man/2001/armor10_1.swf` |
| 玄虚灵冠 | 已有 | `assets/man/2001/helmet10_1.swf` |
| 玄虚灵棒 | 已有 | `assets/man/2001/weapon10_1.swf` |
| 玄虚袈裟 | `assets/icon/prop/113002001.png` | `assets/man/2002/armor10_1.swf` |
| 玄虚僧帽 | `assets/icon/prop/113002002.png` | `assets/man/2002/helmet10_1.swf` |
| 玄虚禅杖 | `assets/icon/prop/113002003.png` | `assets/man/2002/weapon10_1.swf` |
| 玄虚灵袍 | `assets/icon/prop/113003001.png` | `assets/man/2003/armor10_1.swf` |
| 玄虚灵扣 | `assets/icon/prop/113003002.png` | `assets/man/2003/helmet10_1.swf` |
| 玄虚灵刃 | `assets/icon/prop/113003003.png` | `assets/man/2003/weapon10_1.swf` |
| 玄虚仙袍 | `assets/icon/prop/113004001.png` | `assets/man/2004/armor10_1.swf` |
| 玄虚冠帽 | `assets/icon/prop/113004002.png` | `assets/man/2004/helmet10_1.swf` |
| 玄虚灵枪 | `assets/icon/prop/113004003.png` | `assets/man/2004/weapon10_1.swf` |
| 玄虚铠 | `assets/icon/prop/113005001.png` | `assets/man/2005/armor10_1.swf` |
| 玄虚盔 | `assets/icon/prop/113005002.png` | `assets/man/2005/helmet10_1.swf` |
| 玄虚钉耙 | `assets/icon/prop/113005003.png` | `assets/man/2005/weapon10_1.swf` |
| 玄虚衫 | `assets/icon/prop/113006001.png` | `assets/man/2006/armor10_1.swf` |
| 玄虚箍 | `assets/icon/prop/113006002.png` | `assets/man/2006/helmet10_1.swf` |
| 玄虚铲 | `assets/icon/prop/113006003.png` | `assets/man/2006/weapon10_1.swf` |
| 玄虚锦衣 | `assets/icon/prop/113007001.png` | `assets/man/2007/armor10_1.swf` |
| 玄虚玉冠 | `assets/icon/prop/113007002.png` | `assets/man/2007/helmet10_1.swf` |
| 玄虚剑 | `assets/icon/prop/113007003.png` | `assets/man/2007/weapon10_1.swf` |
| 玄虚裳 | `assets/icon/prop/113008001.png` | `assets/man/2008/armor10_1.swf` |
| 玄虚发饰 | `assets/icon/prop/113008002.png` | `assets/man/2008/helmet10_1.swf` |
| 玄虚伞 | `assets/icon/prop/113008003.png` | `assets/man/2008/weapon10_1.swf` |
| 清玉石 | `assets/icon/prop/101005302.png` | — |
| 玄金石 | `assets/icon/prop/101005303.png` | — |
| 一阶培元玉 | `assets/icon/prop/101213001.png` | — |
| 一阶破玄玉 | `assets/icon/prop/101214001.png` | — |
| 一阶清灵玉 | `assets/icon/prop/101215001.png` | — |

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
