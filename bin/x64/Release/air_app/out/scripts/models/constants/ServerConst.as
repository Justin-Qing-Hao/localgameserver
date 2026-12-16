package models.constants
{
   public class ServerConst
   {
      
      public static const ON_PET_UPGRADE:String = "onPetUpgrade";
      
      public static const ON_KICKED:String = "kicked";
      
      public static const ON_USE_LEAGUE_ITEM:String = "onUseLeagueItem";
      
      public static const ON_SEND_CHAT:String = "onSendChat";
      
      public static const ON_SEND_CHAT_PRIVATE:String = "onSendChatPrivate";
      
      public static const ON_TASK_FINISH:String = "onQuestFinish";
      
      public static const ON_TASK_NEW:String = "onQuestNew";
      
      public static const ON_RECHARGE:String = "onRecharge";
      
      public static const ON_NEW_MAIL:String = "onNewMail";
      
      public static const ON_RECHARGE_ACTIVITY:String = "onRechargeActivityFinish";
      
      public static const ON_UNION_JOIN:String = "onJoinLeague";
      
      public static const ON_UNION_LEAGUE:String = "onExitLeague";
      
      public static const ON_ADD_FRIEND_REQUEST:String = "onRequestAddFriend";
      
      public static const ON_VIP_UPGRADE:String = "onVIPUpgrade";
      
      public static const ON_RECHARGE_MONEY:String = "onRechargeMoneyChange";
      
      public static const ON_SMALL_RECHARGE_MONEY:String = "onSmallRechargeActFinish";
      
      public static const ON_RECHARGE_MONEY_2:String = "onActivityRechargePoint";
      
      public static const ON_CHANGE_SOCAIL:String = "onChangeSocialSetting";
      
      public static const ON_PVP_MATCH:String = "onPVPMatchResult";
      
      public static const ON_PVP2_MATCH:String = "onPVP2MatchResult";
      
      public static const ON_PVP2_BEGIN:String = "onPVP2MatchBegin";
      
      public static const onAddTehuiPoint:String = "onAddTehuiPoint";
      
      public static const onHaloResult:String = "onHaloResult";
      
      public static const onRedPacketRecharge:String = "onRedPacketRecharge";
      
      public static const onRedPacketConsume:String = "onRedPacketConsume";
      
      public static const onBaoquanChange:String = "onBaoquanChange";
      
      public static const onSceneBuffChange:String = "onSceneBuffChange";
      
      public static const onBanChat:String = "onBanChat";
      
      public static const onRebirthFinish:String = "onRebirthFinish";
      
      public static const onLeagueWarFinish:String = "onLeagueWarFinish";
      
      public static const onBroadcast:String = "onBroadcast";
      
      public static const onActivityDropAdd:String = "onActivityDropAdd";
      
      public static const GET_SERVER_TIME:String = "scene.userHandler.getCurDateTime";
      
      public static const RECORD_LEAVE:String = "connector.entryHandler.recordLeave";
      
      public static const DELETE_RECORD:String = "connector.roleHandler.deleteRecord";
      
      public static const CREATE_RECORD:String = "connector.roleHandler.createRecord";
      
      public static const SECOND_PASSWORD:String = "connector.entryHandler.setSecondPassword";
      
      public static const CHECK_SECOND_PASSWORD:String = "scene.playerSecondHandler.checkSecondPassword";
      
      public static const ACTIVATE_ACCOUNT:String = "connector.roleHandler.activeUser";
      
      public static const OPEN_PACK:String = "scene.recordHandler.openPack";
      
      public static const ENTER_SCENE:String = "scene.userHandler.enterScene";
      
      public static const SELL_ITEM:String = "scene.itemHandler.sellObject";
      
      public static const SELL_ITEM_MORE:String = "scene.itemHandler.batchSellEquip";
      
      public static const SELL_ITEM_MORE_RUNE:String = "scene.itemHandler.batchSellRune";
      
      public static const USE_ITEM:String = "scene.itemHandler.useItem";
      
      public static const EQU_REFINT:String = "scene.equipHandler.refine";
      
      public static const EQU_RESET:String = "scene.equipHandler.reset";
      
      public static const EQU_RESET_ATTR:String = "scene.equipHandler.resetAttr";
      
      public static const EQU_RESET_CONFIRM:String = "scene.equipHandler.confirmReset";
      
      public static const EQU_ADVANCE:String = "scene.equipHandler.advance";
      
      public static const EQU_ADVANCE_TICKET:String = "scene.equipHandler.advanceWithTicket";
      
      public static const EQU_INLAY:String = "scene.equipHandler.inlay";
      
      public static const EQU_UNINLAY:String = "scene.equipHandler.uninlay";
      
      public static const EQU_UNINLAY_ALL:String = "scene.equipHandler.uninlayAll";
      
      public static const GEM_HOLE_UPGRADE:String = "scene.equipHandler.upgradeHoleQuality";
      
      public static const GEM_RESOLVE:String = "scene.equipHandler.gemResolve";
      
      public static const EQU_INJECT:String = "scene.equipHandler.inject";
      
      public static const EQU_RECAST:String = "scene.equipHandler.recast";
      
      public static const EQU_RECAST_SKILL:String = "scene.equipHandler.recastSkill";
      
      public static const EQU_EXTRACT:String = "scene.equipHandler.extract";
      
      public static const EQU_INHERIT:String = "scene.equipHandler.inheritExtract";
      
      public static const PROP_LOCK:String = "scene.equipHandler.lock";
      
      public static const HEART_UPGRADE:String = "scene.characterHandler.heartUpgrade";
      
      public static const USE_MEDICAL:String = "scene.characterHandler.useMedical";
      
      public static const WRITE_SKILL_SET:String = "scene.playerHandler.setPlayerkeyBoard";
      
      public static const GM_ADD:String = "scene.gmHandler.give";
      
      public static const GM_REMOVE:String = "scene.gmHandler.drop";
      
      public static const EQUIP_ROLE_UP:String = "scene.characterHandler.putOnEquip";
      
      public static const EQUIP_ROLE_DOWN:String = "scene.characterHandler.takeOffEquip";
      
      public static const SKILL_UPGRADE:String = "scene.skillHandler.skillUpgrade";
      
      public static const RESET_SKILL:String = "scene.characterHandler.resetAllSkill";
      
      public static const RESET_JOB:String = "scene.characterHandler.resetJob";
      
      public static const CHANGE_JOB:String = "scene.characterHandler.changeJob";
      
      public static const SEVER_STORE:String = "scene.userHandler.saveClientStore";
      
      public static const GET_USER_INFO:String = "connector.roleHandler.getUserInfo";
      
      public static const TASK_ACCEPT:String = "scene.questHandler.acceptQuest";
      
      public static const TASK_COMMIT:String = "scene.questHandler.commitQuest";
      
      public static const TASK_GET_WANTED:String = "scene.questHandler.getWantedQuestList";
      
      public static const TASK_GIVE_UP:String = "scene.questHandler.giveUpQuest";
      
      public static const TASK_ADD_PROGRESS:String = "scene.questHandler.activeAddQuestProgress";
      
      public static const TEAM_ROOM_CREATE:String = "room.waitingRoomHandler.createWaitingRoom";
      
      public static const TEAM_ROOM_LIST:String = "room.waitingRoomHandler.getWaitingRoomList";
      
      public static const TEAM_ROOM_JION:String = "room.waitingRoomHandler.joinWaitingRoom";
      
      public static const TEAM_ROOM_JION_AUTO:String = "room.waitingRoomHandler.getAutoJoinWaitingRoom";
      
      public static const TEAM_ROOM_EXIT:String = "room.waitingRoomHandler.exitWaitingRoom";
      
      public static const TEAM_ROOM_KICK:String = "room.waitingRoomHandler.kickOutWaitingRoom";
      
      public static const TEAM_ROOM_STATUS:String = "room.waitingRoomHandler.changePlayerStatus";
      
      public static const TEAM_ROOM_SEAT:String = "room.waitingRoomHandler.changeSeat";
      
      public static const TEAM_ROOM_SEAT_SWAP:String = "room.waitingRoomHandler.swapSeat";
      
      public static const TEAM_ROOM_SET_PSW:String = "room.waitingRoomHandler.setPasswordForWaitingRoom";
      
      public static const TEAM_ROOM_SET_DATA:String = "room.waitingRoomHandler.setForWaitingRoom";
      
      public static const TEAM_ROOM_START:String = "room.waitingRoomHandler.createOnlineCopy";
      
      public static const TEAM_ROOM_SEEK:String = "room.waitingRoomHandler.seekRoom";
      
      public static const COPY_BUY_NUM:String = "scene.copyHandler.copyBuyCount";
      
      public static const TEAM_LOG:String = "scene.haloHandler.getHaloDungeonLog";
      
      public static const WEB_STATUS_1:String = "room.waitingRoomHandler.ping";
      
      public static const WEB_STATUS_2:String = "room.waitingRoomHandler.broadcastMessagePingTime";
      
      public static const GET_ACTIVITY_REWARD:String = "scene.activityHandler.getActivityReward";
      
      public static const GET_ARGOT_REWARD:String = "scene.activityHandler.getArgotReward";
      
      public static const GET_FREE_REWARD:String = "scene.activityHandler.getActFreeGift";
      
      public static const GET_ACTIVITY_REWARD_RESET:String = "scene.activityHandler.getResetActivityReward";
      
      public static const STOVE_COMPOSE:String = "scene.itemHandler.compose";
      
      public static const STOVE_ADD_EXP:String = "scene.itemHandler.updateComposeByTicket";
      
      public static const MAGIC_COMPOSE:String = "scene.magicWeaponHandler.compose";
      
      public static const MAGIC_UPGRADE:String = "scene.magicWeaponHandler.upgrade";
      
      public static const MAGIC_ADVANCE:String = "scene.magicWeaponHandler.advance";
      
      public static const MAGIC_RESET_1:String = "scene.magicWeaponHandler.tryResetAttr";
      
      public static const MAGIC_RESET_2:String = "scene.magicWeaponHandler.confirmResetAttr";
      
      public static const MAGIC_RESET_VIP:String = "scene.magicWeaponHandler.tryResetAttrFreeVIP";
      
      public static const MAGIC_RESET_NEW:String = "scene.magicWeaponHandler.tryResetAttrFree";
      
      public static const MAGIC_RUNE_INLAY:String = "scene.magicWeaponHandler.inlayRune";
      
      public static const MAGIC_RUNE_UNINLAY:String = "scene.magicWeaponHandler.uninlayRune";
      
      public static const MAGIC_RUNE_WASH:String = "scene.magicWeaponHandler.tryResetRuneAttr";
      
      public static const MAGIC_RUNE_INHERIT:String = "scene.magicWeaponHandler.inheritRune";
      
      public static const MAGIC_RUNE_WASH_SURE:String = "scene.magicWeaponHandler.confirmResetRuneAttr";
      
      public static const MAGIC_STRING_TRY:String = "scene.magicWeaponHandler.tryResetLuckyAttr";
      
      public static const MAGIC_STRING_SURE:String = "scene.magicWeaponHandler.confirmResetLuckyAttr";
      
      public static const BUY_SHOP:String = "scene.shopHandler.buy";
      
      public static const BUY_MALL:String = "scene.shopHandler.buyMall";
      
      public static const BUY_MALL_MORE:String = "scene.shopHandler.batchBuyMall";
      
      public static const MYSTERY_GET_DATA:String = "scene.shopHandler.getMysteryShop";
      
      public static const MYSTERY_BUY_SHOP:String = "scene.shopHandler.buyMysteryShop";
      
      public static const MYSTERY_BUY_NUM:String = "scene.shopHandler.buyMysteryShopCount";
      
      public static const PH_RENAME:String = "scene.petHandler.changeName";
      
      public static const PH_ENABLE:String = "scene.petHandler.enableSwitch";
      
      public static const PH_EVOLVE:String = "scene.petHandler.evolve";
      
      public static const PH_SWITCH:String = "scene.petHandler.petHorseSwitch";
      
      public static const PH_FREE:String = "scene.petHandler.free";
      
      public static const PH_EQUIP_ON:String = "scene.petHandler.putOnEquip";
      
      public static const PH_EQUIP_DOWN:String = "scene.petHandler.takeOffEquip";
      
      public static const PH_SKILL_MAIN_STUDY:String = "scene.petHandler.studySkill";
      
      public static const PH_SKILL_PASS_STUDY:String = "scene.petHandler.studyPassivitySkill";
      
      public static const PH_SKILL_PASS_REMOVE:String = "scene.petHandler.removePassivitySkill";
      
      public static const PH_SKILL_PASS_UPGRADE:String = "scene.petHandler.upgradePassivitySkill";
      
      public static const PH_SKILL_MAIN_UPGRADE:String = "scene.petHandler.upgradeSkill";
      
      public static const PH_SKILL_AOYI_STUDY:String = "scene.petHandler.studyAoyi";
      
      public static const PH_SKILL_AOYI_UPGRADE:String = "scene.petHandler.upgradeAoyi";
      
      public static const PH_ZZ_EAT_1:String = "scene.petHandler.tryResetPetAttr";
      
      public static const PH_ZZ_EAT_2:String = "scene.petHandler.confirmResetPetAttr";
      
      public static const PH_FACADE_ACTIVE:String = "scene.petHandler.activePetFacade";
      
      public static const PH_FACADE_USE:String = "scene.petHandler.changePetFacade";
      
      public static const PH_FACADE_SHOW:String = "scene.petHandler.setShowFace";
      
      public static const PH_CHANGE_SEX:String = "scene.petHandler.changeSex";
      
      public static const CHAT_TEAM_ROOM:String = "room.waitingRoomHandler.chat";
      
      public static const CHAT_TEAM_UNION:String = "league.leagueHandler.chat";
      
      public static const LOGIN_REWARD:String = "scene.activityHandler.getLandingReward";
      
      public static const LOGIN_REWARD_OTHER:String = "scene.activityHandler.getLandingRewardOther";
      
      public static const LOGIN_REWARD_OTHER_TICKET:String = "scene.activityHandler.getLandingRewardOther_ticket";
      
      public static const LOGIN_REWARD_OTHER_USER_TICKET:String = "scene.activityHandler.getLandingRewardOtherUser_ticket";
      
      public static const LOGIN_REWARD_OTHER_USER:String = "scene.activityHandler.getLandingRewardOtherUser";
      
      public static const LOGIN_REWARD_EXTRA_USER:String = "scene.activityHandler.getExtraActivityReward";
      
      public static const MAIL_GET_INFO:String = "scene.mailHandler.getAllMail";
      
      public static const MAIL_CHANGE_STATUS:String = "scene.mailHandler.changeMailStatus";
      
      public static const MAIL_GET_AND_REMOVE:String = "scene.mailHandler.getAndRemoveMail";
      
      public static const GET_POWER:String = "scene.characterHandler.getPower";
      
      public static const GET_PET_POWER:String = "scene.petHandler.getPetFightPower";
      
      public static const GET_RECHARGE_REWARD:String = "scene.activityHandler.getRechargeActivityReward";
      
      public static const GET_RECHARGE_REWARD_2:String = "scene.activityHandler.useRechargePoint";
      
      public static const GET_SMALL_RECHARGE_REWARD:String = "scene.activityHandler.getSmallRechargeReward";
      
      public static const GET_RECHARGE_REWARD_DRAW:String = "scene.activityHandler.drawRechagreDay";
      
      public static const UNIONT_INFO_GET:String = "league.leagueHandler.getLeagueInfo";
      
      public static const UNIONT_CREATE:String = "scene.leagueHandler.createLeague";
      
      public static const UNIONT_LIST:String = "scene.leagueHandler.getLeagueList";
      
      public static const UNIONT_APPLY_TO_LIST:String = "scene.leagueHandler.getApplyForLeagueList";
      
      public static const UNIONT_APPLY_TO_JOIN:String = "scene.leagueHandler.applyForJoinLeague";
      
      public static const UNIONT_APPLY_TO_PASS:String = "scene.leagueHandler.processApplyForLeague";
      
      public static const UNIONT_APPLY_TO_REPEAL:String = "";
      
      public static const UNIONT_DEVOTE:String = "scene.leagueHandler.leagueDevote";
      
      public static const UNIONT_REDEVOTE:String = "scene.leagueHandler.leagueRedevote";
      
      public static const UNIONT_VITALITY:String = "scene.leagueHandler.getVitalityRank";
      
      public static const UNIONT_RECOMMEND_LIST:String = "scene.leagueHandler.getRecommendList";
      
      public static const UNIONT_RECOMMEND:String = "scene.leagueHandler.recommend";
      
      public static const UNIONT_SET_JOB:String = "scene.leagueHandler.changeJob";
      
      public static const UNIONT_SET_NOTICE:String = "league.leagueHandler.changeAnnouncement";
      
      public static const UNIONT_EXIT:String = "scene.leagueHandler.leaveLeague";
      
      public static const UNIONT_KICK:String = "scene.leagueHandler.kickoutLeague";
      
      public static const UNIONT_REMOVE_ALL_APPLY:String = "scene.leagueHandler.removeAllApplyForLeague";
      
      public static const UNIONT_SEEK_UNION:String = "league.leagueHandler.searchLeague";
      
      public static const UNIONT_WELFARE:String = "scene.leagueHandler.getLeagueRewardNew";
      
      public static const UNIONT_UNFREEZE:String = "scene.leagueHandler.unfreeze";
      
      public static const UNIONT_RENAME:String = "scene.leagueHandler.changeLeagueName";
      
      public static const UNIONT_INTRODUCE_SET:String = "scene.leagueHandler.changeLeagueIntroduction";
      
      public static const UNIONT_INTRODUCE_GET:String = "scene.leagueHandler.getLeagueIntroduction";
      
      public static const UNIONT_LIMIT_SET:String = "scene.leagueHandler.changeLeagueApplyForSetting";
      
      public static const UNIONT_LOG:String = "scene.leagueHandler.getLeagueLog";
      
      public static const UNIONT_GET_LEAVE_MESSAGE:String = "scene.leagueHandler.getAllLeaveWord";
      
      public static const UNIONT_SET_LEAVE_MESSAGE:String = "scene.leagueHandler.leaveWord";
      
      public static const UNIONT_GET_MEMBER:String = "league.leagueHandler.getLeagueMember";
      
      public static const UNIONT_CAMP:String = "scene.gmHandler.changeCamp";
      
      public static const UNIONT_DELETE_MESSAGE:String = "scene.leagueHandler.removeLeaveWord";
      
      public static const UNIONT_WH_SELL:String = "scene.leagueHandler.sellItem";
      
      public static const UNIONT_WH_BUY:String = "scene.leagueHandler.buyItem";
      
      public static const UNIONT_WH_BUY_BY_UN:String = "scene.leagueHandler.buyItemByUnionMoney";
      
      public static const UNIONT_WH_LOG:String = "scene.leagueHandler.getWarehouseLog";
      
      public static const UNIONT_WH_GET:String = "league.leagueHandler.getLeagueWarehouse";
      
      public static const UNIONT_WH_SET_BUY:String = "league.leagueHandler.setJobBuyItemLimit";
      
      public static const UNIONT_BL_GET:String = "scene.leagueHandler.getLeagueApplyForBlockList";
      
      public static const UNIONT_BL_SET:String = "scene.leagueHandler.unblockLeagueApplyFor";
      
      public static const UNIONT_TS_SET:String = "scene.leagueHandler.changeLeagueJobSetting";
      
      public static const UN_WAR_APPLY:String = "league.leagueHandler.applyLeagueWar";
      
      public static const UN_WAR_CHEER:String = "league.leagueHandler.cheerLeagueWar";
      
      public static const UN_WAR_UP_LEVEL:String = "league.leagueHandler.setLeagueWarBuild";
      
      public static const FASHION_RENEW:String = "scene.fashionHandler.renew";
      
      public static const FASHION_SET_SHOW:String = "scene.characterHandler.setShowFashion";
      
      public static const FASHION_COMPUND:String = "scene.fashionHandler.advance";
      
      public static const FASHION_COMPUND_BY_ITEM:String = "scene.fashionHandler.advanceByItem";
      
      public static const FASHION_EXTENDS:String = "scene.fashionHandler.fashionInheritNew";
      
      public static const FASHION_RESOLVE:String = "scene.fashionHandler.discards";
      
      public static const FASHION_BAOZHU:String = "scene.fashionHandler.addBaoZhuExp";
      
      public static const TITLE_ACTIVITE:String = "scene.titleHandler.activeTitle";
      
      public static const TITLE_SET_SHOW:String = "scene.characterHandler.setShowTitle";
      
      public static const GET_GITF:String = "scene.giftHandler.getGift";
      
      public static const MID_AUTUMN_BOCAKE:String = "scene.activityHandler.midBoCake";
      
      public static const MID_AUTUMN_LOG:String = "scene.activityHandler.getMidBoCakeLog";
      
      public static const BUY_COUNT_BY_ENERGY:String = "scene.activityHandler.copyBuyCountByEnergy";
      
      public static const BUY_COUNT_BY_ENERGY_1:String = "scene.activityHandler.buyLandformChallengeCnt";
      
      public static const BUY_COUNT_BY_ENERGY_2:String = "scene.activityHandler.buyDemonTowerCnt";
      
      public static const BUY_COUNT_BY_ENERGY_3:String = "scene.activityHandler.buyWorldBossCnt";
      
      public static const BUY_COUNT_BY_ENERGY_4:String = "scene.activityHandler.buyDungeonTreasureCnt";
      
      public static const GET_TIME_GIFT:String = "scene.activityHandler.getTimeGift";
      
      public static const BM_GETDATA:String = "scene.shopHandler.getBlackMarket";
      
      public static const BM_REFRESH:String = "scene.shopHandler.forceRefreshBlackMarket";
      
      public static const BM_REFRESH_FREE:String = "scene.shopHandler.freeForceRefreshBlackMarket";
      
      public static const BM_BUY:String = "scene.shopHandler.buyBlackMarket";
      
      public static const GET_PERSON:String = "connector.roleHandler.getOfflineUserInfo";
      
      public static const GET_PERSON_CYC:String = "scene.rebirthTowerHandler.getHistory";
      
      public static const EXIT_MAP:String = "map.mainLandHandler.exit";
      
      public static const DOUBLE_LIMITSHOPINFO:String = "scene.shopHandler.getLimitShopInfo";
      
      public static const DOUBLE_BUYLIMITSHOP:String = "scene.shopHandler.buyGlobalLimitShop";
      
      public static const DOUBLE_GETREWARD:String = "scene.activityHandler.getDouble11LoadingReward";
      
      public static const ARENA_HOME:String = "scene.arenaHandler.getArenaInfo";
      
      public static const ARENA_RANK:String = "scene.arenaHandler.getArenaRank";
      
      public static const ARENA_APPLY:String = "scene.arenaHandler.applyFor";
      
      public static const ARENA_UPDATE_FIGHT:String = "scene.arenaHandler.updateArenaFightPower";
      
      public static const ARENA_REPORT:String = "scene.arenaHandler.getArenaBattleLog";
      
      public static const ARENA_REWARD:String = "scene.arenaHandler.getReward";
      
      public static const ARENA_START:String = "scene.arenaHandler.beginArenaBattle";
      
      public static const ARENA_START_TICKET:String = "scene.arenaHandler.beginArenaBattleWithTicket";
      
      public static const ARENA_FIND:String = "scene.arenaHandler.buyArenaCount";
      
      public static const ARENA_PK_DATA:String = "scene.arenaHandler.getArenaUserData";
      
      public static const ARENA_SWEEP:String = "scene.arenaHandler.sweep";
      
      public static const ARENA_SWEEP_PET:String = "scene.petArenaHandler.sweep";
      
      public static const PET_ARENA_SAVE_TEM:String = "scene.petArenaHandler.savePetTeam";
      
      public static const CHAT_FRIEND:String = "scene.userHandler.chat";
      
      public static const GET_SOCIAL_DATA:String = "social.socialHandler.getSocialInfo";
      
      public static const FRIEND_ADD:String = "social.socialHandler.requestAddFriend";
      
      public static const FRIEND_GET_REQUEST:String = "social.socialHandler.getAddFriendRequestInfo";
      
      public static const FRIEND_DO_REQUEST:String = "social.socialHandler.processAddFriendRequest";
      
      public static const FRIEND_REMOVE_ALL_REQUEST:String = "social.socialHandler.removeAllAddFriendRequest";
      
      public static const SOCIAL_REMOVE_FRIEND:String = "social.socialHandler.removeSocialFriend";
      
      public static const SOCIAL_RENAME:String = "scene.socialHandler.setBackupName";
      
      public static const GET_LIVENESS_REWARD:String = "scene.livenessHandler.getReward";
      
      public static const RANK_GET_MY:String = "scene.rankHandler.getMyRank";
      
      public static const RANK_GET_LIST:String = "scene.rankHandler.getRank";
      
      public static const RANK_GET_MY_NEW:String = "scene.rankHandler.getMyRankNew";
      
      public static const RANK_GET_MY_REWARD:String = "scene.rankHandler.getNewRankRewards";
      
      public static const CARD_UPGRADE:String = "scene.cardHandler.upgrade";
      
      public static const CARD_BATTLE_GET:String = "scene.cardHandler.getPublishLandform";
      
      public static const CARD_BATTLE_RELEASE:String = "scene.cardHandler.publishLandform";
      
      public static const CARD_BATTLE_BUY_BOOTH:String = "scene.cardHandler.activeLandformBooth";
      
      public static const CARD_BATTLE_BUY_MAP:String = "scene.cardHandler.activeLandform";
      
      public static const CARD_BATTLE_RECOMMEND:String = "scene.cardHandler.getRecommend";
      
      public static const CARD_FIGHT_LOG:String = "scene.cardHandler.getLandformLog";
      
      public static const CARD_GET_REWARD:String = "scene.cardHandler.getReward";
      
      public static const CARD_GET_RANK_LIST:String = "scene.cardHandler.getRank";
      
      public static const CARD_GET_RANK_MY:String = "scene.cardHandler.getMyRank";
      
      public static const WING_UPGRADE:String = "scene.wingHandler.upgrade";
      
      public static const WING_FACADE_ACTIVE:String = "scene.wingHandler.activeFacade";
      
      public static const WING_FACADE_CHANGE:String = "scene.wingHandler.changeFacade";
      
      public static const WING_FEATHER_INLAY:String = "scene.wingHandler.inlay";
      
      public static const WING_FEATHER_UNINLAY:String = "scene.wingHandler.uninlay";
      
      public static const WING_FEATHER_REST_VIP:String = "scene.wingHandler.featherVIPRest";
      
      public static const WING_FEATHER_REST:String = "scene.wingHandler.featherRest";
      
      public static const WING_FEATHER_REST_TICKET:String = "scene.wingHandler.featherTicketRest";
      
      public static const WING_FEATHER_REST_SURE:String = "scene.wingHandler.featherSureRest";
      
      public static const WING_FEATHER_DISCARD:String = "scene.wingHandler.discard";
      
      public static const WING_FEATHER_DISCARD_MORE:String = "scene.wingHandler.oneKeyDiscard";
      
      public static const WING_FEATHER_ADVANCE:String = "scene.wingHandler.feathterAdvance";
      
      public static const WING_SKILL:String = "scene.wingHandler.upgradeWingSkill";
      
      public static const WING_SET_SHOW:String = "scene.characterHandler.setShowWing";
      
      public static const WING_SET_SKILL_WAR:String = "scene.characterHandler.setWingSkillInWar";
      
      public static const ON_FIREWORKS:String = "onFireworks";
      
      public static const SIGNIN_CURRENT:String = "scene.activityHandler.calendarSignIn";
      
      public static const SIGNIN_AGAIN:String = "scene.activityHandler.calendarReSignIn";
      
      public static const SIGNIN_AHEAD:String = "scene.activityHandler.calendarAheadSignIn";
      
      public static const SIGNIN_REWARD:String = "scene.activityHandler.getCalendarSignInAccumulativeReward";
      
      public static const YX_QUESTION:String = "scene.activityHandler.getYuanxiaoQuest";
      
      public static const YX_ANSWER:String = "scene.activityHandler.yuanxiaoAnswer";
      
      public static const YX_REWARD:String = "scene.activityHandler.getYUanxiaoReward";
      
      public static const GARDEN_GET_INFO:String = "scene.gardenHandler.getGardenInfo";
      
      public static const GARDEN_SOW:String = "scene.gardenHandler.sow";
      
      public static const GARDEN_PICK:String = "scene.gardenHandler.pick";
      
      public static const GARDEN_UPROOT:String = "scene.gardenHandler.uproot";
      
      public static const GARDEN_WATER:String = "scene.gardenHandler.water";
      
      public static const GARDEN_FERTILIZATION:String = "scene.gardenHandler.fertilization";
      
      public static const GARDEN_RIPE:String = "scene.gardenHandler.matureWithTicket";
      
      public static const GARDEN_LOG:String = "garden.gardenLog.getLog";
      
      public static const GARDEN_SOIL_ACTIVE:String = "scene.gardenHandler.activeSoil";
      
      public static const GARDEN_LIST_SIMPLE:String = "scene.gardenHandler.getGardenSimpleInfo";
      
      public static const GARDEN_LIST_DETAIL:String = "scene.gardenHandler.getFriendGardenInfo";
      
      public static const GARDEN_SET_PROTECT:String = "scene.gardenHandler.gardenProtect";
      
      public static const UNBOSS_TIME:String = "scene.leagueHandler.changeBossCopySetting";
      
      public static const UNBOSS_APPLY:String = "scene.leagueHandler.applyBossCopy";
      
      public static const UNBOSS_FIGHT:String = "league.leagueHandler.challengeBoss";
      
      public static const UNBOSS_RANK:String = "scene.leagueHandler.getBossCopyRank";
      
      public static const UNBOSS_LOG:String = "scene.leagueHandler.getBossCopyReport";
      
      public static const UNBOSS_APPLY_TICKET:String = "scene.leagueHandler.applyBossCopyWithTicket";
      
      public static const onJoinLeagueBossCopy:String = "onJoinLeagueBossCopy";
      
      public static const onExitLeagueBossCopy:String = "onExitLeagueBossCopy";
      
      public static const onLeagueBossHpChange:String = "onLeagueBossHpChange";
      
      public static const onFinishLeagueBossCopy:String = "onFinishLeagueBossCopy";
      
      public static const onBossCopyKillRank:String = "onBossCopyKillRank";
      
      public static const onBossCopySelfHit:String = "onBossCopySelfHit";
      
      public static const onJoinWorldBossCopy:String = "onJoinWorldBossCopy";
      
      public static const onExitWorldBossCopy:String = "onExitWorldBossCopy";
      
      public static const onWorldBossHpChange:String = "onWorldBossHpChange";
      
      public static const onFinishWorldBossCopy:String = "onFinishWorldBossCopy";
      
      public static const onWorldBossCopyKillRank:String = "onWorldBossCopyKillRank";
      
      public static const onWorldBossSelfHit:String = "onWorldBossSelfHit";
      
      public static const onFinishTeacherCopy:String = "onFinishTeacherCopy";
      
      public static const onActivityConsumeChange:String = "onActivityConsumeChange";
      
      public static const onActivityRechargeChange:String = "onActivityRechargeChange";
      
      public static const APRIL_INFO:String = "scene.activityHandler.getAprilFoolInfo";
      
      public static const APRIL_REWARD:String = "scene.activityHandler.getAprilFoolReward";
      
      public static const APRIL_GET:String = "scene.activityHandler.getWelfare";
      
      public static const APRIL_RESET:String = "scene.activityHandler.restAprilFoolInfo";
      
      public static const PET_UP_SYSTEM:String = "scene.petHandler.rebirthWithSystem";
      
      public static const PET_UP_MYSELF:String = "scene.petHandler.rebirthWithSelf";
      
      public static const PET_UP_PLAYER:String = "scene.petHandler.rebirthWithPlayer";
      
      public static const PET_UP_RECOMMEND:String = "scene.petHandler.getRecommendMate";
      
      public static const PET_UP_APPLY:String = "scene.petHandler.mateApply";
      
      public static const PET_UP_UN_APPLY:String = "scene.petHandler.cancelMateApply";
      
      public static const PET_UP_GET_APPLY:String = "petMate.petMateHandler.getMateData";
      
      public static const PET_UP_GET_PET:String = "scene.petHandler.finishMate";
      
      public static const MAY_DAY_BEGIN:String = "scene.activityHandler.beginKillPest";
      
      public static const MAY_DAY_BEGIN_TICKET:String = "scene.activityHandler.beginKillPestWithTicket";
      
      public static const MAY_DAY_END:String = "scene.activityHandler.endKillPest";
      
      public static const MAY_DAY_REWARD_1:String = "scene.activityHandler.getWorksMoneyReward";
      
      public static const MAY_DAY_REWARD_2:String = "scene.activityHandler.getKillPestRankReward";
      
      public static const MAY_DAY_RANK:String = "scene.activityHandler.getKillPestRank";
      
      public static const MONEY_CARD_BUY:String = "scene.shopHandler.buyMonthCard";
      
      public static const MONEY_CARD_GET:String = "scene.activityHandler.getMonthCardReward";
      
      public static const PVP_MATCH_START:String = "scene.pvpHandler.matchStart";
      
      public static const PVP_MATCH_CANCEL:String = "scene.pvpHandler.matchCancel";
      
      public static const PVP_MATCH_RANK:String = "scene.pvpHandler.getPVPRank";
      
      public static const PVP_MATCH_MY_RANK:String = "scene.pvpHandler.getMyPVPRank";
      
      public static const PVP_MATCH_REWARD:String = "scene.pvpHandler.getPvpReward";
      
      public static const onPVPFinish:String = "onPVPFinish";
      
      public static const onPVP2Finish:String = "onPVP2Finish";
      
      public static const onPVPVideoFinish:String = "onPVPVideoFinish";
      
      public static const onCopyAbnormal:String = "onCopyAbnormal";
      
      public static const PVP2_SIGLE_MATCH_START:String = "scene.pvp2Handler.singleMatchStart";
      
      public static const PVP2_TEAM_MATCH_START:String = "scene.pvp2Handler.teamMatchStar";
      
      public static const PVP2_MATCH_CANCEL:String = "scene.pvp2Handler.matchCancel";
      
      public static const PVP2_MATCH_RANK:String = "scene.pvp2Handler.getPVP2Rank";
      
      public static const PVP2_MATCH_MY_RANK:String = "scene.pvp2Handler.getMyPVP2Rank";
      
      public static const PVP2_MATCH_REWARD:String = "scene.pvp2Handler.getPvp2Reward";
      
      public static const FAIRY_ACTIVE:String = "scene.fairyHandler.activeFairy";
      
      public static const FAIRY_UPGRADE:String = "scene.fairyHandler.upgrade";
      
      public static const FAIRY_EVOLVE:String = "scene.fairyHandler.evolve";
      
      public static const FAIRY_TRAIN_RANDOM:String = "scene.fairyHandler.fairyRandomTrain";
      
      public static const FAIRY_TRAIN_FIX:String = "scene.fairyHandler.fairyFixTrain";
      
      public static const FAIRY_UP_HALO:String = "scene.fairyHandler.upgradeHalo";
      
      public static const DBOAT_GET_DATA:String = "scene.activityHandler.getDragonData";
      
      public static const DBOAT_START:String = "scene.activityHandler.beginDragonBoat";
      
      public static const DBOAT_START_TICKET:String = "scene.activityHandler.beginDragonBoatWithTicket";
      
      public static const DBOAT_OVER:String = "scene.activityHandler.endDragonBoat";
      
      public static const DBOAT_REWARD:String = "scene.activityHandler.getDragonReward";
      
      public static const SWEEP_START:String = "scene.copyHandler.sweep";
      
      public static const SWEEP_FLS:String = "scene.copyHandler.sweepBuffCopy";
      
      public static const SWEEP_START_CHAPTER:String = "scene.chapterRoleHandler.chapterSweep";
      
      public static const CLOUND_LADDER_START:String = "scene.activityHandler.cloudLadder";
      
      public static const CLOUND_LADDER_START_TICKET:String = "scene.activityHandler.cloudLadderWithTicket";
      
      public static const CLOUND_LADDER_GET:String = "scene.activityHandler.getCloudLadderReward";
      
      public static const STAR_MAZE_BUY:String = "scene.mazeHandler.buy";
      
      public static const STAR_MAZE_EVENT:String = "scene.mazeHandler.selectOption";
      
      public static const STAR_MAZE_BOX:String = "scene.mazeHandler.chooseReward";
      
      public static const STAR_MAZE_FINISHREWARD:String = "scene.mazeHandler.getFinishRewardFree";
      
      public static const STAR_MAZE_FINISHREWARD_TICKET:String = "scene.mazeHandler.getFinishRewardWithTicket";
      
      public static const JUMP_START:String = "scene.activityHandler.beginJump";
      
      public static const JUMP_START_TICKET:String = "scene.activityHandler.beginJumpWithTicket";
      
      public static const JUMP_GET:String = "scene.activityHandler.endJump";
      
      public static const BAG_TO_WAREHOUSE:String = "scene.recordHandler.bagToWarehouse";
      
      public static const WAREHOUSE_BAG_TO:String = "scene.recordHandler.warehouseToBag";
      
      public static const BAG_TO_SUPERWAREHOUSE:String = "scene.recordHandler.bagToSuperWarehouse";
      
      public static const SUPERWAREHOUSE_BAG_TO:String = "scene.recordHandler.superWarehouseToBag";
      
      public static const TEACH_BEGIN:String = "scene.activityHandler.beginAnswerTeach";
      
      public static const TEACH_BEGIN_TICKET:String = "scene.activityHandler.beginAnswerTeachWithTicket";
      
      public static const TEACH_END:String = "scene.activityHandler.endAnswerTeach";
      
      public static const NATIONAL_DAY_SIGNIN:String = "scene.activityHandler.nationalDaySignIn";
      
      public static const NATIONAL_DAY_RESIGNIN:String = "scene.activityHandler.nationalDayReSignIn";
      
      public static const NATIONAL_DAY_REWARD:String = "scene.activityHandler.getNationDayAccumulativeReward";
      
      public static const NATIONAL_DAY_GET:String = "scene.activityHandler.getNationalDaySignInInfo";
      
      public static const OLDPLAY_RETURN_REWARD:String = "scene.activityHandler.getOldPlayerReturnReward";
      
      public static const OLDPLAY_RETURN_LOGIN_REWARD:String = "scene.activityHandler.getOldPlayerLandingReward";
      
      public static const CLIMB_START:String = "scene.activityHandler.beginClimbHigh";
      
      public static const CLIMB_START_TICKET:String = "scene.activityHandler.beginClimbHighWithTicket";
      
      public static const CLIMB_GET:String = "scene.activityHandler.endClimbHigh";
      
      public static const CLIMB_RANK:String = "scene.activityHandler.getClimbHighRank";
      
      public static const CLIMB_MY_RANK:String = "scene.activityHandler.getMyClimbHighRank";
      
      public static const DAILY_TASK_SIGNIN:String = "scene.dailyTaskHandler.dailyTaskSignIn";
      
      public static const DAILY_TASK_REWARD:String = "scene.dailyTaskHandler.getReward";
      
      public static const CHECK_CDKEY:String = "scene.activityHandler.checkCDKeyIsUsed";
      
      public static const D11D_DATA:String = "scene.activityHandler.getDouble11Data";
      
      public static const D11D_BUY:String = "scene.shopHandler.double11Buy";
      
      public static const D11D_ACTIVE:String = "scene.activityHandler.activeDouble11Dog";
      
      public static const D11D_KEYTODOG:String = "scene.activityHandler.double11Code2Dog";
      
      public static const D11D_DOGTOKEY:String = "scene.activityHandler.double11Dog2Code";
      
      public static const D11D_LOTTERY:String = "scene.activityHandler.double11Lottery";
      
      public static const D11D_GETMONEY:String = "scene.activityHandler.bisectDouble11Reward";
      
      public static const WISH_GET_INFO:String = "scene.activityHandler.getWishPoolInfo";
      
      public static const WISH_WISHING:String = "scene.activityHandler.wish";
      
      public static const WISH_REWARD:String = "scene.activityHandler.getWishReward";
      
      public static const PET_TOWER_RESET:String = "scene.petHandler.resetPetChallengeDungeon";
      
      public static const PET_TOWER_NEXT:String = "scene.petHandler.toNextLayer";
      
      public static const PET_TOWER_TEAM:String = "scene.petHandler.savePetDungeonTeam";
      
      public static const PET_TOWER_START:String = "scene.petHandler.beginChallengeDungeon";
      
      public static const PET_TOWER_OVER:String = "scene.petHandler.endChallengeDugeon";
      
      public static const PH_PREV_LAYER:String = "scene.petHandler.resetPreLayer";
      
      public static const FM_SAVE:String = "scene.userMazeHandler.saveMaze";
      
      public static const FM_GET_DATA:String = "scene.userMazeHandler.getMazeData";
      
      public static const FM_START:String = "scene.userMazeHandler.beginChallenge";
      
      public static const FM_END:String = "scene.userMazeHandler.endChallenge";
      
      public static const FM_RANK:String = "scene.userMazeHandler.getRank";
      
      public static const FM_RECOMMEND:String = "scene.userMazeHandler.recommend";
      
      public static const FM_OPEN_POS:String = "scene.userMazeHandler.unlockPos";
      
      public static const FM_RENAME:String = "scene.userMazeHandler.changeName";
      
      public static const FM_BUY_SKIN:String = "scene.userMazeHandler.unlockSkin";
      
      public static const FM_BUY_SKINS:String = "scene.userMazeHandler.batchUnlockSkin";
      
      public static const FM_GET_MY:String = "scene.userMazeHandler.getMyUserMaze";
      
      public static const FM_ITEM_BUY:String = "scene.userMazeHandler.buyItem";
      
      public static const FM_ITEM_USE:String = "scene.userMazeHandler.useItem";
      
      public static const CGM_WORLD:String = "scene.activityHandler.getNPCCheerData";
      
      public static const CGM_FREE:String = "scene.activityHandler.gmCheer";
      
      public static const CGM_TICKET:String = "scene.activityHandler.gmCheerWithTicket";
      
      public static const CGM_REWARD:String = "scene.activityHandler.getGmCheerReward";
      
      public static const COLLECT_START:String = "scene.petHandler.collect";
      
      public static const COLLECT_FINISH_TICKET:String = "scene.petHandler.collectFinishWithTicket";
      
      public static const COLLECT_REWARD:String = "scene.petHandler.getCollectReward";
      
      public static const COLLECT_REMOVE:String = "scene.petHandler.resetCollect";
      
      public static const COLLECT_PHOTO_REWARD:String = "scene.petHandler.getCollectPhotoReward";
      
      public static const COLLECT_PHOTO_REMOVE:String = "scene.petHandler.removePetAlbum";
      
      public static const BOSS_UPGARDE:String = "scene.monsterCardHandler.upgrade";
      
      public static const BOSS_LOTTERY:String = "scene.monsterCardHandler.lottery";
      
      public static const PS_SHOW_LIKE:String = "scene.userHandler.criticise";
      
      public static const PS_HIDE_LIKE:String = "scene.userHandler.setHideList";
      
      public static const TTR_ESCORT:String = "scene.tongtianHandler.escort";
      
      public static const TTR_GET_ESCORT_LIST:String = "scene.tongtianHandler.getEscortList";
      
      public static const TTR_BEGIN_ATTACK:String = "scene.tongtianHandler.beginAttack";
      
      public static const TTR_END_ATTACK:String = "scene.tongtianHandler.endAttack";
      
      public static const TTR_MY_ROB_EVENT:String = "scene.tongtianHandler.getMyRobEvent";
      
      public static const TTR_GET_REWARD:String = "scene.tongtianHandler.getReward";
      
      public static const TTR_REFRESH:String = "scene.tongtianHandler.freshEscortGood";
      
      public static const TTR_GET_LOG:String = "scene.tongtianHandler.getLog";
      
      public static const TTR_GET_ROB_EVENT:String = "scene.tongtianHandler.getRobEvent";
      
      public static const TTR_FINISH_NOW:String = "scene.tongtianHandler.finishNow";
      
      public static const TTR_HIRE_APPLY:String = "scene.tongtianHandler.hireApply";
      
      public static const TTR_HIRE_LIST:String = "scene.tongtianHandler.getHiredList";
      
      public static const TTR_HIRE_MY_NUM:String = "scene.tongtianHandler.getMyHiredCount";
      
      public static const TTR_BUY_TARGET:String = "scene.tongtianHandler.freshEscortGoodWithTicket";
      
      public static const DT_TO_LAYER:String = "scene.demonTowerHandler.switchToLayer";
      
      public static const DT_TO_BUY_COUNT:String = "scene.demonTowerHandler.buyChallengeNum";
      
      public static const HW_BUY_MONEY:String = "scene.activityHandler.buyHolidayMoney";
      
      public static const HW_BUY_WELFARE:String = "scene.activityHandler.buyHolidayWelfare";
      
      public static const HW_GET_REWARD:String = "scene.activityHandler.getHolidayWelfare";
      
      public static const SP_CREATE:String = "scene.userHandler.create2ndPwd";
      
      public static const SP_DEL_TIME:String = "scene.userHandler.forceReset2ndPwd";
      
      public static const SP_DEL_QUE_PSW:String = "scene.userHandler.reset2ndPwd";
      
      public static const SP_TIME_CANCEL:String = "scene.userHandler.cancelReset2ndPwdCD";
      
      public static const SP_CHANGE:String = "scene.userHandler.change2ndPwd";
      
      public static const SP_CHECK:String = "scene.userHandler.canUseTicket";
      
      public static const ST_STSJ:String = "scene.apprenticeshipHandler.getApprenticeshipData";
      
      public static const ST_STSJ_JY:String = "scene.apprenticeshipHandler.getApprenticeshipSimpleData";
      
      public static const ST_CS:String = "scene.apprenticeshipHandler.chushi";
      
      public static const ST_DJJL:String = "scene.apprenticeshipHandler.getPrenticeLevelGift";
      
      public static const ST_JCST:String = "scene.apprenticeshipHandler.discardApprenticeship";
      
      public static const ST_SQBS:String = "scene.apprenticeshipHandler.apprentice";
      
      public static const ST_XTTJ:String = "scene.apprenticeshipHandler.getMasterRecommendList";
      
      public static const ST_STJ:String = "scene.apprenticeshipHandler.toSystemRecommend";
      
      public static const ST_TDLB:String = "scene.apprenticeshipHandler.getApprenticeRequest";
      
      public static const ST_CLBS:String = "scene.apprenticeshipHandler.processApprenticeRequest";
      
      public static const ST_XY:String = "scene.apprenticeshipHandler.setManifesto";
      
      public static const ST_MG:String = "scene.apprenticeshipHandler.changeNotice";
      
      public static const ST_LY:String = "scene.apprenticeshipHandler.leaveWord";
      
      public static const ST_LYSC:String = "scene.apprenticeshipHandler.deleteLeaveWord";
      
      public static const ST_LWJS:String = "scene.apprenticeshipHandler.addApprenticeCnt";
      
      public static const ST_SK:String = "scene.apprenticeshipHandler.giveLessons";
      
      public static const ST_XUEYI:String = "scene.apprenticeshipHandler.getBuffer";
      
      public static const ST_TMR:String = "scene.apprenticeshipHandler.getTeacherMoneyReward";
      
      public static const WB_ROOM_INFO:String = "scene.worldBossHandler.getWorldBossRoomList";
      
      public static const WB_JOIN_FIGHT:String = "scene.worldBossHandler.joinWorldBossCopy";
      
      public static const WB_BUY_COUNT:String = "scene.worldBossHandler.buyWorldBossCnt";
      
      public static const FOR_EQUIP:String = "scene.formationHandler.equip";
      
      public static const FOR_UNEQUIP:String = "scene.formationHandler.unequip";
      
      public static const FOR_DISCARD:String = "scene.formationHandler.discardFormationFlag";
      
      public static const FOR_WASH:String = "scene.formationHandler.formationFlagRest";
      
      public static const FOR_WASH_SURE:String = "scene.formationHandler.formationFlagSureRest";
      
      public static const FOR_RESOLVE_MORE:String = "scene.formationHandler.oneKeyDiscardFormationFlag";
      
      public static const WR_ACTIVE:String = "scene.equipHandler.activeWardRobe";
      
      public static const WR_PUTON:String = "scene.characterHandler.putOnEquip";
      
      public static const WR_TAKEOFF:String = "scene.characterHandler.takeOffEquip";
      
      public static const LD_LAND_REWARD:String = "scene.activityHandler.getValentineDayLandingReward";
      
      public static const LD_DAY_REWARD:String = "scene.activityHandler.getValentineDayDailyReward";
      
      public static const LD_GET_CODE:String = "scene.activityHandler.getValentineDayActiveCode";
      
      public static const LD_BUY_CODE:String = "scene.activityHandler.buyValentineDayCode";
      
      public static const LD_ACTIVE_CODE:String = "scene.activityHandler.useValentineDayCode";
      
      public static const LD_REFRESH_CODE:String = "scene.activityHandler.refreshValentineDayCodeStatus";
      
      public static const BUY_BAOXIANG_NUM:String = "scene.copyHandler.buyDungeonTreasureCnt";
      
      public static const CAKE_MAKE_ITEM:String = "scene.activityHandler.makeCake";
      
      public static const CAKE_MAKE_REWART:String = "scene.activityHandler.getCakeReward";
      
      public static const MID_PT_BEGIN:String = "scene.activityHandler.beginPuzzle";
      
      public static const MID_PT_COMPLETE:String = "scene.activityHandler.endPuzzle";
      
      public static const PWC_CONFIG:String = "scene.petWorldCupHandler.getWorldCupConfig";
      
      public static const PWC_CREATE_AREA_DATA:String = "scene.petWorldCupHandler.genPetWorldCupAreaData";
      
      public static const PWC_CREATE_FINAL_DATA:String = "scene.petWorldCupHandler.genPetWorldCupData";
      
      public static const PWC_PK_AREA_DATA:String = "scene.petWorldCupHandler.getPetWorldCupAreaData";
      
      public static const PWC_PK_AREA_START:String = "scene.petWorldCupHandler.beginPetWorldCupAreaBattle";
      
      public static const PWC_PK_AREA_END:String = "scene.petWorldCupHandler.endPetWorldCupAreaBattle";
      
      public static const PWC_PK_FINAL_DATA:String = "scene.petWorldCupHandler.getPetWorldCupData";
      
      public static const PWC_PK_FINAL_START:String = "scene.petWorldCupHandler.beginPetWorldCupBattle";
      
      public static const PWC_PK_FINAL_END:String = "scene.petWorldCupHandler.endPetWorldCupBattle";
      
      public static const PWC_LAYOUT_SAVE:String = "scene.petWorldCupHandler.updatePetWorldCupTeam";
      
      public static const PWC_RANK:String = "scene.petWorldCupHandler.getPetWorldCupRank";
      
      public static const PWC_GUESS:String = "scene.petWorldCupHandler.guessChampion";
      
      public static const PWC_ACTIVE_BADGE:String = "scene.petHandler.activeBadge";
      
      public static const PWC_UPDOWN_BADGE:String = "scene.petHandler.replaceBadge";
      
      public static const ORR_OLD_CODE:String = "scene.activityHandler.oldRecordInvite";
      
      public static const ORR_OLD_ALL:String = "scene.activityHandler.getAllMyInvite";
      
      public static const ORR_OLD_SCORE:String = "scene.activityHandler.getInviteReward";
      
      public static const ORR_OLD_REMOVE:String = "scene.activityHandler.removeInvitee";
      
      public static const ORR_GET_REWARD:String = "scene.activityHandler.getReturnPointReward";
      
      public static const HALO_ACTIVE:String = "scene.haloHandler.activeHalo";
      
      public static const HALO_TRAIN:String = "scene.haloHandler.trainHalo";
      
      public static const HALO_EQUIP:String = "scene.haloHandler.equipHalo";
      
      public static const GET_DUNGENONID:String = "scene.haloHandler.getDungeonId";
      
      public static const BUY_HALO_CNT:String = "scene.haloHandler.buyHaloRewardCnt";
      
      public static const HALO_RESOLVE:String = "scene.haloHandler.haloItemResolve";
      
      public static const HALO_FACADE_ACTIVE:String = "scene.haloHandler.activeFacade";
      
      public static const HALO_FACADE_USE:String = "scene.haloHandler.changeFacade";
      
      public static const HALO_SET_SHOW:String = "scene.characterHandler.setShowHalo";
      
      public static const RED_PACKET:String = "scene.activityHandler.getRedPacketReward";
      
      public static const TK_GET_ID:String = "scene.copyHandler.getDungeonWingId";
      
      public static const TK_BUY_ID:String = "scene.copyHandler.buyDungeonWingCnt";
      
      public static const getRechargeLandingReward:String = "scene.activityHandler.getRechargeLandingReward";
      
      public static const SS_UPGRADE:String = "scene.skillHandler.upgradeSecretSkill";
      
      public static const SS_EQUIP:String = "scene.skillHandler.equipSecretSill";
      
      public static const SS_CLEAR:String = "scene.skillHandler.resetSecretSkill";
      
      public static const GAME_45_START:String = "scene.dragonTreasureHandler.goNext";
      
      public static const GAME_45_CHOOSE:String = "scene.dragonTreasureHandler.guessChoose";
      
      public static const SERECT_RESOLVE:String = "scene.skillHandler.secretItemResolve";
      
      public static const FAIRY_SEND_START:String = "scene.fairyHandler.collect";
      
      public static const FAIRY_SEND_REWARD:String = "scene.fairyHandler.getCollectReward";
      
      public static const FAIRY_SEND_REFRESH:String = "scene.fairyHandler.refreshCollectTask";
      
      public static const FAIRY_SEND_ADDNUM:String = "scene.fairyHandler.buyCollectCount";
      
      public static const FAIRY_SEND_RESENT:String = "scene.fairyHandler.reset";
      
      public static const FAIRY_SEND_COMPLETE:String = "scene.fairyHandler.complete";
      
      public static const TONG_TIAN:String = "scene.giftHandler.getTongTianBuff";
      
      public static const CLICK_COUNT:String = "scene.userHandler.clientClick";
      
      public static const PET_ELF_STRONG:String = "scene.petHandler.refinePetElf";
      
      public static const PET_ELF_EVOLVE:String = "scene.petHandler.advancePetElf";
      
      public static const PET_ELF_REBIRTH:String = "scene.petHandler.rebirthPetElf";
      
      public static const PET_ELF_FREE:String = "scene.petHandler.freePetElf";
      
      public static const PET_ELF_SELECT_REWARD:String = "scene.petHandler.choosePetElfLotteryWish";
      
      public static const PET_ELF_GET_REWARD:String = "scene.petHandler.petElfLottery";
      
      public static const LEVEL_BAG:String = "scene.giftHandler.getLevelGift";
      
      public static const GREET_CART_LEVEL:String = "scene.activityHandler.upgradeGreetCard";
      
      public static const GREET_CART_REWARD:String = "scene.activityHandler.getGreetCardBuff";
      
      public static const GREET_CART_REWARD2:String = "scene.activityHandler.getGreetCard2Buff";
      
      public static const REPORT:String = "scene.userHandler.zmreport";
      
      public static const DF_MAKE:String = "scene.activityHandler.stoveRefine";
      
      public static const DF_MAKE_TICKET:String = "scene.activityHandler.stoveRefine_ticket";
      
      public static const DF_DEL_CD:String = "scene.activityHandler.stoveRefineCancelCD";
      
      public static const DF_UPGRADE:String = "scene.activityHandler.stoveUpgrade";
      
      public static const DF_RANK:String = "scene.activityHandler.getAllStoveFirstUser";
      
      public static const DF_INFO:String = "scene.activityHandler.getStove";
      
      public static const SM_SIGNIN:String = "scene.activityHandler.getSigninMonthDayReward";
      
      public static const SM_RESIGNIN:String = "scene.activityHandler.resigninMonthDayReward";
      
      public static const SM_REWARD:String = "scene.activityHandler.getSigninMonthTotalReward";
      
      public static const SM_EXALT:String = "scene.activityHandler.openSigninMonthZhizun";
      
      public static const CP_HEAT:String = "scene.activityHandler.getCampAgainstCampHeat";
      
      public static const CP_SELECT:String = "scene.activityHandler.selectCampAgainstCamp";
      
      public static const CP_TURN:String = "scene.activityHandler.turnCampAgainst";
      
      public static const CP_REWARD_WIN_LOST:String = "scene.activityHandler.getCampAgainstReward";
      
      public static const CP_REWARD_LEVEL:String = "scene.activityHandler.getCampAgainstLevelReward";
      
      public static const CR_FIGHT_START:String = "scene.chapterRoleHandler.beginChapterDungeon";
      
      public static const CR_FIGHT_END:String = "scene.chapterRoleHandler.endChapterDungeon";
      
      public static const CR_FABAO_ACTIVE:String = "scene.chapterRoleHandler.activeAmulet";
      
      public static const CR_FABAO_UPGRADE:String = "scene.chapterRoleHandler.upgradeAmulet";
      
      public static const CR_TALENT_ACTIVE:String = "scene.chapterRoleHandler.activeTalent";
      
      public static const CR_TALENT_UPGRADE:String = "scene.chapterRoleHandler.upgradeTalent";
      
      public static const CR_SKILL_UPGRADE:String = "scene.chapterRoleHandler.upgradeSkill";
      
      public static const CR_SKILL_RESET:String = "scene.chapterRoleHandler.resetSkill";
      
      public static const CR_SKILL_SAVE:String = "scene.chapterRoleHandler.setKeyboard";
      
      public static const CR_FABAO_RESET:String = "scene.chapterRoleHandler.resetAmulet";
      
      public static const CR_BUY_TS:String = "scene.chapterRoleHandler.unlockSpecialReward";
      
      public static const CR_GET_REWARD:String = "scene.chapterRoleHandler.getStarReward";
      
      public static const TREE_W_LOG:String = "scene.activityHandler.treePlantingExpLog";
      
      public static const TREE_W_SOW:String = "scene.activityHandler.treePlantingSowing";
      
      public static const TREE_W_GAME_START:String = "scene.activityHandler.treePlantingGameBegin";
      
      public static const TREE_W_GAME_OVER:String = "scene.activityHandler.treePlantingGameEnd";
      
      public static const TREE_W_WATER_I:String = "scene.activityHandler.treePlantingWater_self";
      
      public static const TREE_W_WATER_HE:String = "scene.activityHandler.treePlantingWater_other";
      
      public static const TREE_W_INFO:String = "scene.activityHandler.getTreePlantingData";
      
      public static const TREE_W_REWARD:String = "scene.activityHandler.getTreePlantingReward";
      
      public static const CHECK_WORD:String = "scene.userHandler.checkFilterword";
      
      public static const BEGIN_RELIC:String = "scene.activityHandler.beginRelicTreasure";
      
      public static const END_RELIC:String = "scene.activityHandler.endRelicTreasure";
      
      public static const TRAIN_PROGRESS:String = "scene.characterHandler.trainProgress";
      
      public static const ACHIEVE_REWARD:String = "scene.questHandler.getAchievementReward";
      
      public static const ACHIEVE_RANK_MY:String = "scene.rankHandler.getMyAchievementRank";
      
      public static const ACHIEVE_RANK_ALL:String = "scene.rankHandler.getRank";
      
      public static const GET_CONSUME_GIFT:String = "scene.activityHandler.getConsumeGift";
      
      public static const PROP_EXCHANGE:String = "scene.itemHandler.propExchange";
      
      public static const WHITE_DRAGON_SUPER:String = "scene.activityHandler.openWhiteDragonSuper";
      
      public static const ACTIVITY_JOB:String = "scene.activityHandler.setActivityClose";
      
      public static const LR_REWARD_MORE:String = "scene.activityHandler.getSummerLoginRewards";
      
      public static const LR_REWARD_ONE:String = "scene.activityHandler.getSummerLoginReward";
      
      public static const OPEN_ZZ:String = "scene.activityHandler.openSummerHighLvLogin";
      
      public static const CT_GET_REWARD:String = "scene.rebirthTowerHandler.getReward";
      
      public static const CT_RANK:String = "scene.rebirthTowerHandler.getRank";
      
      public static const CT_GET_VOTE:String = "scene.rebirthTowerHandler.getVoteInfo";
      
      public static const CT_SET_VOTE:String = "scene.rebirthTowerHandler.vote";
      
      public static const PW_INIT_DATA:String = "scene.petPvpHandler.getPetPVPInfo";
      
      public static const PW_SET_LIST:String = "scene.petPvpHandler.setPetLib";
      
      public static const PW_PET_UPGRADE:String = "cene.petPvpHandler.addSysPetLv";
      
      public static const PW_SET_FIGHT_GROUP:String = "scene.petPvpHandler.setBattleGroup";
      
      public static const PW_SET_FULU_GROUP:String = "scene.petPvpHandler.setTallyGroup";
      
      public static const PW_SET_TIANFU_GROUP:String = "scene.petPvpHandler.setTianFuGroup";
      
      public static const PW_START_MATCH:String = "scene.petPvpHandler.matchStart";
      
      public static const PW_CANCEL_MATCH:String = "scene.petPvpHandler.matchCancel";
      
      public static const PW_RANK_INFO:String = "scene.petPvpHandler.getPVPRank";
      
      public static const PW_RANK_MY:String = "scene.petPvpHandler.getMyPVPRank";
      
      public static const onPetPvpBtlChangeState:String = "onPetPvpBtlChangeState";
      
      public static const onPetPVPFinish:String = "onPetPVPFinish";
      
      public static const GET_MIN_YEAR_REWARD:String = "scene.activityHandler.getYearReward";
      
      public static const THREE_HIT_START:String = "scene.activityHandler.startEliminate";
      
      public static const THREE_HIT_MOVE:String = "scene.activityHandler.useBallEliminate";
      
      public static const THREE_HIT_REWARD:String = "scene.activityHandler.getEliminateReward";
      
      public static const THREE_HIT_RANK:String = "scene.activityHandler.getEliminateActRank";
      
      public static const THREE_HIT_RANK_MY:String = "scene.activityHandler.getMyRankEliminate";
      
      public static const NEW_ROLE_VOTE_GET:String = "scene.userHandler.getNewRoleVote";
      
      public static const NEW_ROLE_VOTE:String = "scene.userHandler.newRoleVote";
      
      public static const VOTE_GET:String = "scene.userHandler.getVote";
      
      public static const VOTE_SET:String = "scene.userHandler.vote";
      
      public static const WS_ADVANCE:String = "scene.characterHandler.advanceWeaponSpirit";
      
      public static const WS_SETSHOW:String = "scene.characterHandler.setShowWeaponSpirit";
      
      public static const GET_GC:String = "scene.activityHandler.getGrowthChallenge";
      
      public static const BUY_GC:String = "scene.activityHandler.buyGrowthChallenge";
      
      public function ServerConst()
      {
         super();
      }
   }
}

