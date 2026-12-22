package models.vo.module
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.drops.DropConfigVO;
   import com.wdcgame.engine.model.proxy.MonsterProxy;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.VoBasic;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.configs.BuffRewardConfigVO;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.ExpConfigVO;
   import models.vo.NpcVo;
   import models.vo.PetConfigVO;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyExpVo;
   import models.vo.fairy.FairyFeedVo;
   import models.vo.fairy.FairyHaloVo;
   import models.vo.fairy.FairyIdVo;
   import models.vo.fairy.FairyTrainHelperVo;
   import models.vo.fairy.FairyTrainVo;
   import models.vo.fairy.FairyVo;
   import models.vo.pet.PetAoyiSkillVo;
   import models.vo.pet.PetAttributeResetVo;
   import models.vo.pet.PetAwakeSkillVo;
   import models.vo.pet.PetBattleFuLuVo;
   import models.vo.pet.PetBattleHelperVo;
   import models.vo.pet.PetBattleLockerAttVo;
   import models.vo.pet.PetBattleLockerVo;
   import models.vo.pet.PetChallengDungeonVo;
   import models.vo.pet.PetChallengeLayerVo;
   import models.vo.pet.PetCharacterVo;
   import models.vo.pet.PetElfAdvanceVo;
   import models.vo.pet.PetElfAttVo;
   import models.vo.pet.PetElfLotteryVo;
   import models.vo.pet.PetElfRefinePropVo;
   import models.vo.pet.PetElfRefineVo;
   import models.vo.pet.PetElfVo;
   import models.vo.pet.PetEvolveVo;
   import models.vo.pet.PetExpFeedVo;
   import models.vo.pet.PetFacadeVo;
   import models.vo.pet.PetLabelVo;
   import models.vo.pet.PetLibVo;
   import models.vo.pet.PetPerksVo;
   import models.vo.pet.PetQualityUpVo;
   import models.vo.pet.PetRecommendVo;
   import models.vo.pet.PetSkillConfigVo;
   import models.vo.pet.PetSkillLevVo;
   import models.vo.pet.PetSkillStudyVo;
   import models.vo.pet.PetSwitchVo;
   import models.vo.pet.PetTrainMaxVo;
   import models.vo.pet.PetTrainVo;
   import models.vo.pet.PetWorldCupGroupHelperVo;
   import models.vo.pet.PetWorldCupGroupVo;
   import models.vo.refine.EquAdvanceVo;
   import models.vo.refine.EquExtractItemVo;
   import models.vo.refine.EquExtractVo;
   import models.vo.refine.EquRecastOpenVo;
   import models.vo.refine.EquRefineVo;
   import models.vo.refine.EquResetVo;
   import models.vo.refine.Equ2RefineVo;
   import models.vo.refine.Equ2RefineExpVo;
   import models.vo.wing.DungeonWingHelperVo;
   import models.vo.wing.FeatherAdvanceVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingIdVo;
   import models.vo.wing.WingSkillVo;
   import models.vo.wing.WingVo;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.utils.Unify;
   import xingdou.MazeDungeonManager;
   
   public class ItemVoManager extends Singleton
   {
      
      private static const useNewParse:Boolean = true;
      
      private var voDictionary:Dictionary;
      
      private var jsonDictionary:Dictionary;
      
      private var classDictionary:Dictionary;
      
      private var vosDictionary:Dictionary;
      
      private var _jsonSource:Object;
      
      private var tempId:Number = 0;
      
      public function ItemVoManager()
      {
         super();
      }
      
      public static function getIns() : ItemVoManager
      {
         return Singleton.getIns(ItemVoManager);
      }
      
      public function initJson(param1:Dictionary, param2:int) : void
      {
         if(param2 == 2)
         {
            _jsonSource = param1;
         }
         else
         {
            _jsonSource = {};
         }
         jsonDictionary = param1;
         voDictionary = new Dictionary();
         vosDictionary = new Dictionary();
         initClass();
      }
      
      private function initClass() : void
      {
         classDictionary = new Dictionary();
         classDictionary["Prop"] = PropVo;
         classDictionary["Equipment"] = EquipmentVo;
         classDictionary["Magicweapon"] = MagicweaponVo;
         classDictionary["Title"] = TitleVo;
         classDictionary["Fashion"] = FashionVo;
         classDictionary["Wing"] = WingVo;
         classDictionary["WingId"] = WingIdVo;
         classDictionary["WingFacade"] = WingFacadeVo;
         classDictionary["Feather"] = FeatherVo;
         classDictionary["Tips"] = TipsVo;
         classDictionary["ObjectType"] = ObjectTypeVo;
         classDictionary["PowerAttribute"] = PowerAttributeVo;
         classDictionary["EXP"] = ExpConfigVO;
         classDictionary["EquAdvance"] = EquAdvanceVo;
         classDictionary["EquRefine"] = EquRefineVo;
         classDictionary["EquReset"] = EquResetVo;
         classDictionary["Equ2Refine"] = Equ2RefineVo;
         classDictionary["Equ2RefineExp"] = Equ2RefineExpVo;
         classDictionary["SpiritOrbAtt"] = SpiritOrbAttVo;
         classDictionary["SpiritCore"] = SpiritCoreVo;
         classDictionary["EquInherit"] = EquInheritVo;
         classDictionary["Medical"] = MedicalVo;
         classDictionary["Heart"] = HeartVo;
         classDictionary["HeartLev"] = HeartLevVo;
         classDictionary["SkillLev"] = SkillLevVo;
         classDictionary["ChangeJob"] = ChangeJobVo;
         classDictionary["RoleReset"] = RoleResetVo;
         classDictionary["TaskType"] = TaskVo;
         classDictionary["Reward"] = RewardVo;
         classDictionary["Activity"] = ActivityVo;
         classDictionary["Compose"] = ComposeVo;
         classDictionary["ComposeLevel"] = ComposeLevelVo;
         classDictionary["MagicweaponLev"] = MagicweaponLevVo;
         classDictionary["Npc"] = NpcVo;
         classDictionary["Shop"] = ShopVo;
         classDictionary["Pet"] = PetConfigVO;
         classDictionary["PetPerks"] = PetPerksVo;
         classDictionary["PetSkill"] = PetSkillConfigVo;
         classDictionary["PetSwitch"] = PetSwitchVo;
         classDictionary["PetEvolve"] = PetEvolveVo;
         classDictionary["PetSkillStudy"] = PetSkillStudyVo;
         classDictionary["PetTrain"] = PetTrainVo;
         classDictionary["CreateRole"] = CreateRoleVo;
         classDictionary["Stronger"] = StrongerVo;
         classDictionary["MagicweaponEments"] = MagicweaponEmentsVo;
         classDictionary["PetCharacter"] = PetCharacterVo;
         classDictionary["Notice"] = NoticeVo;
         classDictionary["FunctionOpen"] = FunctionOpenVo;
         classDictionary["MagicweaponReset"] = MagicweaponResetVo;
         classDictionary["DungeonHelper"] = DungeonHelperVo;
         classDictionary["Mall"] = MallVo;
         classDictionary["LandingReward"] = LandingRewardVo;
         classDictionary["RechargeActivity"] = RechargeActivityVo;
         classDictionary["OpenPack"] = OpenPackVo;
         classDictionary["Union"] = UnionVo;
         classDictionary["UnionDevote"] = UnionDevoteVo;
         classDictionary["UnionFunction"] = UnionFunctionVo;
         classDictionary["UnionWelfare"] = UnionWelfareVo;
         classDictionary["FashionSuit"] = FashionSuitVo;
         classDictionary["FashionGrade"] = FashionGradeVo;
         classDictionary["RoleIcon"] = RoleIconVo;
         classDictionary["FashionInherit"] = FashionInheritVo;
         classDictionary["BuffScene"] = BuffSceneConfigVo;
         classDictionary["BuffReward"] = BuffRewardConfigVO;
         classDictionary["TitleOpen"] = TitleOpenVo;
         classDictionary["MysteryShop"] = MysteryShopVo;
         classDictionary["VIP"] = VIPVo;
         classDictionary["VIPIcon"] = VIPIconVo;
         classDictionary["GiftBag"] = GiftBagVo;
         classDictionary["AttributeOrder"] = AttributeOrderVo;
         classDictionary["MidAutumn"] = MidAutumnVo;
         classDictionary["MidAutumnPoints"] = MidAutumnPointsVo;
         classDictionary["UnionReDevote"] = UnionReDevoteVo;
         classDictionary["FastBuy"] = FastBuyVo;
         classDictionary["TimeEnergy"] = TimeEnergyVo;
         classDictionary["BlackMarket"] = BlackMarketVo;
         classDictionary["GlobalBuy"] = GlobalBuyVo;
         classDictionary["Double11Landing"] = Double11LandingVo;
         classDictionary["MagicweaponAdvance"] = MagicweaponAdvanceVo;
         classDictionary["ChallengeApply"] = ChallengeApplyVo;
         classDictionary["ChallengeRankReward"] = ChallengeRankRewardVo;
         classDictionary["Challenge"] = ChallengeVo;
         classDictionary["Liveness"] = LivenessVo;
         classDictionary["LivenessReward"] = LivenessRewardVo;
         classDictionary["GemResolve"] = GemResolveVo;
         classDictionary["GemPunch"] = GemPunchVo;
         classDictionary["Drop"] = DropConfigVO;
         classDictionary["Card"] = CardVo;
         classDictionary["Landform"] = LandformVo;
         classDictionary["LandformBooth"] = LandformBoothVo;
         classDictionary["AutoInit"] = AutoInitVo;
         classDictionary["LandformPublishReward"] = LandformPublishRewardVo;
         classDictionary["QualityColor"] = QualityColorVo;
         classDictionary["SignIn"] = SignInVo;
         classDictionary["YuanXiaoGuess"] = YuanXiaoGuessVo;
         classDictionary["YuanXiao"] = YuanXiaoVo;
         classDictionary["Garden"] = GardenVo;
         classDictionary["GardenPlant"] = GardenPlantVo;
         classDictionary["GardenLand"] = GardenLandVo;
         classDictionary["AprilFool"] = AprilFoolVo;
         classDictionary["Welfare"] = WelfareVo;
         classDictionary["LandingRewardOther"] = LandingRewardOtherVo;
         classDictionary["PetRecommend"] = PetRecommendVo;
         classDictionary["PetQualityUp"] = PetQualityUpVo;
         classDictionary["PetLib"] = PetLibVo;
         classDictionary["WorkersDay"] = WorkersDayVo;
         classDictionary["WorkersPoint"] = WorkersPointVo;
         classDictionary["WorkersReward"] = WorkersRewardVo;
         classDictionary["UnionWelfareNew"] = UnionWelfareNewVo;
         classDictionary["LevelTaskChange"] = LevelTaskChangeVo;
         classDictionary["MonthCard"] = MonthCardVo;
         classDictionary["PvpGrade"] = PvpGradeVo;
         classDictionary["PvpMatch"] = PvpMatchVo;
         classDictionary["Fairy"] = FairyVo;
         classDictionary["FairyId"] = FairyIdVo;
         classDictionary["FairyExp"] = FairyExpVo;
         classDictionary["FairyFeed"] = FairyFeedVo;
         classDictionary["FairyEvolve"] = FairyEvolveVo;
         classDictionary["DragonBoatItem"] = DragonBoatItemVo;
         classDictionary["DragonBoatGroup"] = DragonBoatGroupVo;
         classDictionary["DragonBoatReward"] = DragonBoatRewardVo;
         classDictionary["DragonBoat"] = DragonBoatVo;
         classDictionary["FashionInheritNew"] = FashionInheritNewVo;
         classDictionary["ConsumeConfig"] = ConsumeConfigVo;
         classDictionary["Sweep"] = SweepVo;
         classDictionary["NewPlayerTask"] = NewPlayerTaskVo;
         classDictionary["CloudLadder"] = CloudLadderVo;
         classDictionary["CloudLadderHelp"] = CloudLadderHelpVo;
         classDictionary["ToolTopIcon"] = ToolTopIconVo;
         classDictionary["FairyTrain"] = FairyTrainVo;
         classDictionary["FairyTrainHelper"] = FairyTrainHelperVo;
         classDictionary["Jump"] = JumpVo;
         classDictionary["JumpItem"] = JumpItemVo;
         classDictionary["GardenProtect"] = GardenProtectVo;
         classDictionary["Teach"] = TeachVo;
         classDictionary["TeachGuess"] = TeachGuessVo;
         classDictionary["TimeGift"] = TimeGiftVo;
         classDictionary["PvpReward"] = PvpRewardVo;
         classDictionary["NationalDay"] = NationalDayVo;
         classDictionary["NationalDayReward"] = NationalDayRewardVo;
         classDictionary["OldPlayerReturn"] = OldPlayerReturnVo;
         classDictionary["LandingRewardOtherReturnUser"] = LandingRewardOtherReturnUserVo;
         classDictionary["LandingRewardOtherUser"] = LandingRewardOtherUserVo;
         classDictionary["ClimbHigh"] = ClimbHighVo;
         classDictionary["ClimbHighItem"] = ClimbHighItemVo;
         classDictionary["DailyTask"] = DailyTaskVo;
         classDictionary["DailyTaskHelper"] = DailyTaskHelperVo;
         classDictionary["DailyTaskSignIn"] = DailyTaskSignInVo;
         classDictionary["DailyTaskReward"] = DailyTaskRewardVo;
         classDictionary["EquInject"] = EquInjectVo;
         classDictionary["Double11Shop"] = Double11ShopVo;
         classDictionary["Double11Dog"] = Double11DogVo;
         classDictionary["Double11Common"] = Double11CommonVo;
         classDictionary["ShopHelp"] = ShopHelpVo;
         classDictionary["Wish"] = WishVo;
         classDictionary["WishCommon"] = WishCommonVo;
         classDictionary["PetChallengDungeon"] = PetChallengDungeonVo;
         classDictionary["PetChallengeLayer"] = PetChallengeLayerVo;
         classDictionary["PetSkillLev"] = PetSkillLevVo;
         classDictionary["PetLabel"] = PetLabelVo;
         classDictionary["FreeMazeItem"] = FreeMazeItemVo;
         classDictionary["FreeMazeShop"] = FreeMazeShopVo;
         classDictionary["Cheer"] = CheerVo;
         classDictionary["CheerHelper"] = CheerHelperVo;
         classDictionary["Collect"] = CollectVo;
         classDictionary["CollectPhoto"] = CollectPhotoVo;
         classDictionary["CollectPhotoReward"] = CollectPhotoRewardVo;
         classDictionary["MonsterCard"] = MonsterCardVo;
         classDictionary["MonsterCardLevel"] = MonsterCardLevelVo;
         classDictionary["MonsterCardLottery"] = MonsterCardLotteryVo;
         classDictionary["PetAoyiSkill"] = PetAoyiSkillVo;
         classDictionary["PetTrainMax"] = PetTrainMaxVo;
         classDictionary["PetAwakeSkill"] = PetAwakeSkillVo;
         classDictionary["TongtianRiver"] = TongtianRiverVo;
         classDictionary["TongtianRiverDisaster"] = TongtianRiverDisasterVo;
         classDictionary["TongtianRiverEscortTarget"] = TongtianRiverEscortTargetVo;
         classDictionary["TongtianRiverShip"] = TongtianRiverShipVo;
         classDictionary["OpenTime"] = OpenTimeVo;
         classDictionary["OnlineReward"] = OnlineRewardVo;
         classDictionary["FairyHalo"] = FairyHaloVo;
         classDictionary["Rune"] = RuneVo;
         classDictionary["DemonTowerChallenge"] = DemonTowerChallengeVo;
         classDictionary["MagicweaponEffect"] = MagicweaponEffectVo;
         classDictionary["HolidayWelfareHelper"] = HolidayWelfareHelperVo;
         classDictionary["HolidayWelfare"] = HolidayWelfareVo;
         classDictionary["HolidayWelfareTask"] = HolidayWelfareTaskVo;
         classDictionary["ModuleNotice"] = ModuleNoticeVo;
         classDictionary["SecondPassword"] = SecondPasswordVo;
         classDictionary["SecondPasswordQuestion"] = SecondPasswordQuestionVo;
         classDictionary["PetAttributeReset"] = PetAttributeResetVo;
         classDictionary["PetExpFeed"] = PetExpFeedVo;
         classDictionary["Teacher"] = TeacherVo;
         classDictionary["TeacherCondition"] = TeacherConditionVo;
         classDictionary["TeacherEnlightening"] = TeacherEnlighteningVo;
         classDictionary["TeacherReward"] = TeacherRewardVo;
         classDictionary["TeacherLearn"] = TeacherLearnVo;
         classDictionary["TeacherDungeon"] = TeacherDungeonVo;
         classDictionary["TeacherMoneyReward"] = TeacherMoneyRewardVo;
         classDictionary["WorldBoss"] = WorldBossVo;
         classDictionary["WorldBossHelper"] = WorldBossHelperVo;
         classDictionary["Formation"] = FormationVo;
         classDictionary["FormationFlag"] = FormationFlagVo;
         classDictionary["ToolBottom"] = ToolBottomVo;
         classDictionary["EntranceEffect"] = EntranceEffectVo;
         classDictionary["WardRobe"] = WardRobeVo;
         classDictionary["WardRobeSkinIndex"] = WardRobeSkinIndexVo;
         classDictionary["Pvp2Grade"] = Pvp2GradeVo;
         classDictionary["Pvp2Match"] = Pvp2MatchVo;
         classDictionary["Pvp2Reward"] = Pvp2RewardVo;
         classDictionary["Lover"] = LoverVo;
         classDictionary["LoverTask"] = LoverTaskVo;
         classDictionary["PetFacade"] = PetFacadeVo;
         classDictionary["SafeLev"] = SafeLevVo;
         classDictionary["EquRecast"] = EquRecastVo;
         classDictionary["EquRecastExp"] = EquRecastExpVo;
         classDictionary["EquRecastOpen"] = EquRecastOpenVo;
         classDictionary["EquExtract"] = EquExtractVo;
         classDictionary["EquExtractItem"] = EquExtractItemVo;
         classDictionary["DungeonTreasureShare"] = DungeonTreasureShareVo;
         classDictionary["UnionWarehouse"] = UnionWarehouseVo;
         classDictionary["MakeCake"] = MakeCakeVo;
         classDictionary["PetWorldCupGroup"] = PetWorldCupGroupVo;
         classDictionary["PetWorldCupGroupHelper"] = PetWorldCupGroupHelperVo;
         classDictionary["OldRecordTask"] = OldRecordTaskVo;
         classDictionary["OldRecordReturn"] = OldRecordReturnVo;
         classDictionary["OldRecordReward"] = OldRecordRewardVo;
         classDictionary["RechargeTehui"] = RechargeTehuiVo;
         classDictionary["PetBadge"] = PetBadgeVo;
         classDictionary["FeatherAdvance"] = FeatherAdvanceVo;
         classDictionary["Halo"] = HaloVo;
         classDictionary["HaloDrop"] = HaloDropVo;
         classDictionary["HaloHelper"] = HaloHelperVo;
         classDictionary["HaloTrain"] = HaloTrainVo;
         classDictionary["HaloDungeon"] = HaloDungeonVo;
         classDictionary["RedPacket"] = RedPacketVo;
         classDictionary["HaloItemResolve"] = HaloItemResolveVo;
         classDictionary["WingSkill"] = WingSkillVo;
         classDictionary["DungeonWingHelper"] = DungeonWingHelperVo;
         classDictionary["HaloFacade"] = HaloFacadeVo;
         classDictionary["RechargeLandingRewardUser"] = RechargeLandingRewardUserVo;
         classDictionary["SkillInit"] = SkillInitVo;
         classDictionary["SecretSkill"] = SecretSkillVo;
         classDictionary["DragonTreasureMap_0"] = DragonTreasureMap_0Vo;
         classDictionary["DragonTreasureMap_1"] = DragonTreasureMap_1Vo;
         classDictionary["DragonTreasureMap_2"] = DragonTreasureMap_2Vo;
         classDictionary["DragonTreasureMap_3"] = DragonTreasureMap_3Vo;
         classDictionary["DragonTreasureMap_11"] = DragonTreasureMap_1Vo;
         classDictionary["DragonTreasureMap_12"] = DragonTreasureMap_2Vo;
         classDictionary["DragonTreasureMap_13"] = DragonTreasureMap_3Vo;
         classDictionary["DragonTreasureMap_21"] = DragonTreasureMap_1Vo;
         classDictionary["DragonTreasureMap_22"] = DragonTreasureMap_2Vo;
         classDictionary["DragonTreasureMap_23"] = DragonTreasureMap_3Vo;
         classDictionary["DragonTreasureGuess"] = DragonTreasureGuessVo;
         classDictionary["DragonTreasureTask"] = DragonTreasureTaskVo;
         classDictionary["DragonTreasureHelper"] = DragonTreasureHelperVo;
         classDictionary["StrongerHelper"] = StrongerHelperVo;
         classDictionary["StrongerResources"] = StrongerResourcesVo;
         classDictionary["StrongerShow"] = StrongerShowVo;
         classDictionary["StrongerScore"] = StrongerScoreVo;
         classDictionary["FairySend"] = FairySendVo;
         classDictionary["FairySendHelp"] = FairySendHelpVo;
         classDictionary["ShopMore"] = ShopMoreVo;
         classDictionary["PetElf"] = PetElfVo;
         classDictionary["PetElfAtt"] = PetElfAttVo;
         classDictionary["PetElfRefineProp"] = PetElfRefinePropVo;
         classDictionary["PetElfRefine"] = PetElfRefineVo;
         classDictionary["PetElfAdvance"] = PetElfAdvanceVo;
         classDictionary["SecretItemResolve"] = SecretItemResolveVo;
         classDictionary["PetElfLottery"] = PetElfLotteryVo;
         classDictionary["LevelBag"] = LevelBagVo;
         classDictionary["GreetCard"] = GreetCardVo;
         classDictionary["GreetCardLevel"] = GreetCardLevelVo;
         classDictionary["ReportMessage"] = ReportMessageVo;
         classDictionary["Stove"] = StoveVo;
         classDictionary["StoveHelper"] = StoveHelperVo;
         classDictionary["StoveTask"] = StoveTaskVo;
         classDictionary["SigninMonthHelper"] = SigninMonthHelperVo;
         classDictionary["SigninMonthTotal"] = SigninMonthTotalVo;
         classDictionary["SigninMonth"] = SigninMonthVo;
         classDictionary["CampAgainst"] = CampAgainstVo;
         classDictionary["ChapterRole"] = ChapterRoleVo;
         classDictionary["ChapterRoleAtt"] = ChapterRoleAttVo;
         classDictionary["ChapterRoleHelper"] = ChapterRoleHelperVo;
         classDictionary["ChapterRoleMagicweapon"] = ChapterRoleMagicweaponVo;
         classDictionary["ChapterRoleReward"] = ChapterRoleRewardVo;
         classDictionary["ChapterRoleSkillLev"] = ChapterRoleSkillLevVo;
         classDictionary["ChapterRoleTalent"] = ChapterRoleTalentVo;
         classDictionary["ChapterRoleTask"] = ChapterRoleTaskVo;
         classDictionary["SuperWarehouse"] = SuperWarehouseVo;
         classDictionary["SpeedDevelop"] = SpeedDevelopVo;
         classDictionary["BlackMarket_activity"] = BlackMarket_activityVo;
         classDictionary["Achievement"] = AchievementVo;
         classDictionary["AchievementTree"] = AchievementTreeVo;
         classDictionary["AchievementReward"] = AchievementRewardVo;
         classDictionary["TreeWater"] = TreeWaterVo;
         classDictionary["TreeWaterTask"] = TreeWaterTaskVo;
         classDictionary["RelicEvent"] = RelicEventVo;
         classDictionary["RelicGuess"] = RelicGuessVo;
         classDictionary["RelicTask"] = RelicTaskVo;
         classDictionary["RelicTreasure"] = RelicTreasureVo;
         classDictionary["GreetCard2"] = GreetCard2Vo;
         classDictionary["ConsumerGift"] = ConsumerGiftVo;
         classDictionary["PropExchange"] = PropExchangeVo;
         classDictionary["Resource"] = ResourceVO;
         classDictionary["WhiteDragonHelper"] = WhiteDragonHelperVo;
         classDictionary["WhiteDragonTask"] = WhiteDragonTaskVo;
         classDictionary["HelpTip"] = HelpTipVo;
         classDictionary["LandingReward15"] = LandingReward15Vo;
         classDictionary["LandingReward15Helper"] = LandingReward15HelperVo;
         classDictionary["RechargeDraw"] = RechargeDrawVo;
         classDictionary["FashionExtract"] = FashionExtractVo;
         classDictionary["WhiteDragonReward"] = WhiteDragonRewardVo;
         classDictionary["CyclicTrial"] = CyclicTrialVo;
         classDictionary["CyclicTrialReward"] = CyclicTrialRewardVo;
         classDictionary["UnionWarCheer"] = UnionWarCheerVo;
         classDictionary["UnionWarHelper"] = UnionWarHelperVo;
         classDictionary["PetBattleFuLu"] = PetBattleFuLuVo;
         classDictionary["PetBattleHelper"] = PetBattleHelperVo;
         classDictionary["PetBattleLocker"] = PetBattleLockerVo;
         classDictionary["PetBattleLockerAtt"] = PetBattleLockerAttVo;
         classDictionary["Handbook"] = HandbookVo;
         classDictionary["YearMinLandingReward"] = YearMinLandingRewardVo;
         classDictionary["ThreeHitHelper"] = ThreeHitHelperVo;
         classDictionary["ThreeHitEnergy"] = ThreeHitEnergyVo;
         classDictionary["WeaponSpirit"] = WeaponSpiritVo;
         classDictionary["GrowthHelper"] = GrowthHelperVo;
         classDictionary["GrowthChallengeReward"] = GrowthChallengeRewardVo;
         classDictionary["GrowthChallengeTask"] = GrowthChallengeTaskVo;
         classDictionary["GrowthNewPlayerTask"] = GrowthNewPlayerTaskVo;
         classDictionary["Vote"] = VoteVo;
         classDictionary["Emoji"] = EmojiVo;
         classDictionary["MaxYearHelper"] = MaxYearHelperVo;
         classDictionary["MaxYearTask"] = MaxYearTaskVo;
         classDictionary["RechargeSmall"] = RechargeSmallVo;
         initCommonConfig();
      }
      
      private function initCommonConfig() : void
      {
         var _loc2_:Object = getConfigJsonByName("ActivityCommon")["1"];
         for(var _loc1_:String in _loc2_)
         {
            ActivityCommon[_loc1_] = _loc2_[_loc1_];
         }
         _loc2_ = getConfigJsonByName("MidAutumn")["3"];
         for(_loc1_ in _loc2_)
         {
            MidConfigConst[_loc1_] = _loc2_[_loc1_];
         }
         _loc2_ = getConfigJsonByName("FreeMazeCommon")["1"];
         for(_loc1_ in _loc2_)
         {
            FreeMazeCommon[_loc1_] = _loc2_[_loc1_];
         }
      }
      
      public function getConfigJsonByName(param1:*) : Object
      {
         var _loc2_:* = null;
         this.initJsonSource(param1);
         return this._jsonSource[param1];
      }
      
      public function getPropConfigName(param1:*) : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = param1.toString();
         var _loc2_:String = "";
         if(_loc4_.length == 9 || _loc4_.length == 11)
         {
            _loc3_ = getPropClass(param1);
            if(_loc3_ == 10)
            {
               _loc2_ = "Prop";
            }
            else if(_loc3_ == 11)
            {
               _loc2_ = "Equipment";
            }
            else if(_loc3_ == 12)
            {
               _loc2_ = "Fashion";
            }
            else if(_loc3_ == 13)
            {
               _loc2_ = "Magicweapon";
            }
            else if(_loc3_ == 14)
            {
               _loc2_ = "Title";
            }
            else if(_loc3_ == 15)
            {
               _loc2_ = "Wing";
            }
            else if(_loc3_ == 19)
            {
               _loc2_ = "Fairy";
            }
            else if(_loc3_ == 16)
            {
               _loc2_ = "Feather";
            }
            else if(_loc3_ == 17)
            {
               _loc2_ = "Pet";
            }
            else if(_loc3_ == 18)
            {
               _loc2_ = "Card";
            }
            else if(_loc3_ == 20)
            {
               _loc2_ = "MonsterCard";
            }
            else if(_loc3_ == 21)
            {
               _loc2_ = "Rune";
            }
            else if(_loc3_ == 22)
            {
               _loc2_ = "FormationFlag";
            }
            else if(_loc3_ == 24)
            {
               _loc2_ = "PetElf";
            }
            else if(_loc3_ == 30)
            {
               _loc2_ = "EntranceEffect";
            }
            else if(_loc3_ == 29)
            {
               _loc2_ = "Emoji";
            }
         }
         return _loc2_;
      }
      
      public function getConfigVoByProperty(param1:String, param2:*, param3:String) : Object
      {
         var _loc6_:Object = null;
         this.initJsonSource(param3);
         _loc6_ = this._jsonSource[param3];
         var _loc4_:int = 0;
         for each(var _loc5_:Object in _loc6_)
         {
            if(_loc5_[param1] == param2)
            {
               _loc4_ = int(_loc5_["id"]);
            }
         }
         if(_loc4_ > 0)
         {
            return getConfigVoById(_loc4_,param3);
         }
         return null;
      }
      
      public function getConfigVoById(param1:*, param2:String = null, param3:Boolean = false) : Object
      {
         var _loc6_:VoBasic = null;
         var _loc5_:Object = null;
         var _loc4_:String = null;
         tempId = param1;
         if(param2 == null)
         {
            _loc4_ = getPropConfigName(param1);
            _loc5_ = voDictionary[param1];
            param2 = _loc4_;
            if(_loc5_ == null)
            {
               _loc6_ = createVo(param2,param1);
               voDictionary[param1] = _loc6_;
            }
            else
            {
               _loc6_ = voDictionary[param1];
            }
         }
         else
         {
            if(voDictionary[param2] == null)
            {
               voDictionary[param2] = {};
            }
            _loc5_ = voDictionary[param2][param1];
            if(param3 == false)
            {
               if(_loc5_ == null)
               {
                  _loc6_ = createVo(param2,param1);
                  voDictionary[param2][param1] = _loc6_;
               }
               else
               {
                  _loc6_ = voDictionary[param2][param1];
               }
            }
            else
            {
               _loc6_ = createVo(param2,param1);
            }
         }
         return _loc6_;
      }
      
      public function hasConfigVoById(param1:*, param2:String = null) : Boolean
      {
         var _loc3_:Object = null;
         if(param2 == null)
         {
            param2 = getPropConfigName(param1);
         }
         if(param2 == "")
         {
            return false;
         }
         this.initJsonSource(param2);
         _loc3_ = this._jsonSource[param2][param1];
         return _loc3_ != null;
      }
      
      private function initJsonSource(param1:*) : void
      {
         if(!this._jsonSource[param1])
         {
            try
            {
               this._jsonSource[param1] = JSON.parse(jsonDictionary[param1]);
            }
            catch(error:Error)
            {
               throw new NullError(param1 + "找不到id:" + tempId + ",试着在通关GM/删除GM里面删除这个id");
            }
         }
      }
      
      private function createVo(param1:String, param2:*) : VoBasic
      {
         var _loc4_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:VoBasic = null;
         this.initJsonSource(param1);
         _loc3_ = this._jsonSource[param1];
         _loc4_ = _loc3_[param2];
         _loc5_ = new classDictionary[param1]();
         if(_loc4_)
         {
            _loc5_.buildFromObject(_loc4_);
            return _loc5_;
         }
         return null;
      }
      
      public function getPropVoById(param1:int) : PropVo
      {
         return getConfigVoById(param1) as PropVo;
      }
      
      public function getResourceIdById(param1:int) : Number
      {
         return Object(getConfigVoById(param1)).resourceId;
      }
      
      public function getPropName(param1:int) : String
      {
         return String(getPropAttribute(param1,"name"));
      }
      
      public function getPropPrice(param1:int) : int
      {
         return int(getPropAttribute(param1,"price"));
      }
      
      public function getPropQuality(param1:int, param2:int = 1) : int
      {
         return int(getPropAttribute(param1,"quality"));
      }
      
      public function getPropPart(param1:int) : String
      {
         return String(getPropAttribute(param1,"part"));
      }
      
      public function getPropPropType(param1:int) : int
      {
         var _loc2_:int = -1;
         return int(getPropAttribute(param1,"propType"));
      }
      
      public function getPropClass(param1:*) : int
      {
         return int(param1.toString().substr(0,2));
      }
      
      public function getPropAttribute(param1:int, param2:String) : Object
      {
         var _loc4_:Object = null;
         var _loc3_:* = null;
         if(hasConfigVoById(param1))
         {
            _loc4_ = getConfigVoById(param1);
            return _loc4_[param2];
         }
         return null;
      }
      
      public function getTipsContentById(param1:int) : String
      {
         var _loc2_:TipsVo = null;
         if(hasConfigVoById(param1,"Tips"))
         {
            _loc2_ = getConfigVoById(param1,"Tips") as TipsVo;
            return _loc2_.contentText;
         }
         return "暂无TIPS配置" + param1;
      }
      
      public function getTipByIndex(param1:int, param2:int) : String
      {
         var _loc3_:String = getTipsContentById(param1);
         return _loc3_.split(";")[param2];
      }
      
      public function getTipReplace(param1:int, param2:*) : String
      {
         return getTipIdAndReplace(param1,"num",param2);
      }
      
      public function getTipReplaces(param1:int, param2:Array) : String
      {
         return getTipIdAndReplaces(param1,"num",param2);
      }
      
      public function getTipIdAndReplace(param1:int, param2:String, param3:*) : String
      {
         var _loc4_:String = getTipsContentById(param1);
         return _loc4_.replace(param2,param3);
      }
      
      public function getTipIdAndReplaces(param1:int, param2:String, param3:Array) : String
      {
         var _loc4_:String = getTipsContentById(param1);
         return getContentAndReplaces(_loc4_,param3,param2);
      }
      
      public function getContentAndReplaces(param1:String, param2:Array, param3:String = "num") : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            param1 = param1.replace(param3,_loc4_);
            _loc5_++;
         }
         return param1;
      }
      
      public function hasConfig(param1:String) : Boolean
      {
         if(!classDictionary)
         {
            return false;
         }
         return classDictionary.hasOwnProperty(param1);
      }
      
      public function getConfigVosByKey(param1:String, param2:Boolean = true) : Array
      {
         var _loc5_:Array = null;
         var _loc3_:Object = null;
         if(param2 || !vosDictionary[param1])
         {
            _loc5_ = [];
            _loc3_ = getConfigData(param1);
            for(var _loc4_:String in _loc3_)
            {
               _loc5_.push(getConfigVoById(_loc3_[_loc4_].id,param1));
            }
            vosDictionary[param1] = _loc5_;
            return _loc5_;
         }
         return vosDictionary[param1];
      }
      
      public function getConfigData(param1:String) : Object
      {
         var _loc2_:* = null;
         this.initJsonSource(param1);
         return this._jsonSource[param1];
      }
      
      public function setConfigData(param1:String, param2:*, param3:Object) : void
      {
         this._jsonSource[param1][param2] = param3;
      }
      
      public function getExpConfigVO(param1:int) : ExpConfigVO
      {
         return getConfigVoById(param1,"EXP") as ExpConfigVO;
      }
      
      public function getSkillVo(param1:int) : SkillConfigVO
      {
         return SkillModelManager.getIns().getSkillConfigVOByID(param1);
      }
      
      public function getPetSkillVo(param1:int) : PetSkillConfigVo
      {
         return getConfigVoById(param1,"PetSkill") as PetSkillConfigVo;
      }
      
      public function getRoleVo(param1:int) : RoleConfigVO
      {
         return ManModelManager.getIns().getManById(param1);
      }
      
      public function getLevelConfigVo(param1:int) : LevelConfigVO
      {
         return LevelModelManager.getIns().getLevelByID(param1);
      }
      
      public function getTaskName(param1:int) : String
      {
         var _loc2_:Object = getConfigVoById(param1,"TaskType");
         return _loc2_ ? _loc2_.name : "无任务";
      }
      
      public function getLevelConfigName(param1:int) : String
      {
         var _loc2_:LevelConfigVO = getLevelConfigVo(param1);
         return _loc2_ ? _loc2_.name : "无关卡";
      }
      
      public function getLevelRecordById(param1:int) : LevelRecordVO
      {
         return LevelModelManager.getIns().getRecordById(param1);
      }
      
      public function isPassLevel(param1:*) : Boolean
      {
         var _loc5_:LevelRecordVO = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(Number(param1) > 0)
         {
            _loc5_ = getLevelRecordById(param1);
            if(_loc5_)
            {
               return _loc5_.passNum > 0;
            }
         }
         else if(param1 is String)
         {
            _loc3_ = String(param1).split(";");
            _loc2_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = getLevelRecordById(_loc3_[_loc4_]);
               if(_loc5_ && _loc5_.passNum > 0)
               {
                  _loc2_++;
               }
               _loc4_++;
            }
            return _loc2_ == _loc3_.length;
         }
         return false;
      }
      
      public function isLevelNum(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(_loc4_ == null)
         {
            return false;
         }
         if(_loc4_.difficult == 2)
         {
            _loc3_ = ModelManager.getNightmareDailyCount(param1);
            if(_loc3_ < 1)
            {
               return false;
            }
         }
         var _loc5_:LevelRecordVO = getLevelRecordById(param1);
         if(_loc5_)
         {
            _loc6_ = _loc5_.dailyCountMax;
            _loc2_ = _loc5_.dailyCount;
            if(_loc6_ == -1)
            {
               return true;
            }
            return _loc6_ > _loc5_.dailyCount;
         }
         return true;
      }
      
      public function getSceneConfigVo(param1:int) : SceneConfigVO
      {
         return LevelModelManager.getIns().getSceneConfigVo(param1);
      }
      
      public function getResourceVo(param1:*) : ResourceVO
      {
         return ResourceManager.getIns().getResourceByID(param1);
      }
      
      public function getLevelVos() : Array
      {
         var _loc1_:Dictionary = LevelModelManager.getIns().getAll();
         var _loc2_:Array = [];
         for each(var _loc3_:LevelConfigVO in _loc1_)
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function getDungeonHelpers(param1:int) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Array = getConfigVosByKey("DungeonHelper");
         var _loc2_:Array = [];
         Unify.arraySortByParam(_loc4_,"id");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            if(_loc3_.type == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function getDungeonHelperNumRemain(param1:int) : int
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = getDungeonHelpers(param1);
         Unify.arraySortByParam(_loc3_,"id");
         var _loc9_:DungeonHelperVo = _loc3_[0];
         var _loc4_:int = getLevelConfigVo(_loc9_.id).dailyCountMax;
         if(_loc9_.resetType == 1)
         {
            _loc4_ = _loc9_.challengeNumMax;
         }
         var _loc7_:int = 0;
         var _loc5_:Vector.<Number> = _loc9_.shareDailyDungeonId;
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc8_];
            _loc7_ += getLevelRecordById(_loc2_).dailyCount;
            _loc8_++;
         }
         _loc6_ = _loc4_ - _loc7_;
         return _loc6_ > 0 ? _loc6_ : 0;
      }
      
      public function getFightNumRemain(param1:int) : int
      {
         var _loc2_:int = getLevelConfigVo(param1).dailyCountMax;
         var _loc4_:int = getLevelRecordById(param1).dailyCount;
         var _loc3_:int = _loc2_ - _loc4_;
         return _loc3_ > 0 ? _loc3_ : 0;
      }
      
      public function getCurrentSceneVo() : SceneConfigVO
      {
         var _loc2_:int = UserModelManager.getIns().currentSceneId;
         return ItemVoManager.getIns().getSceneConfigVo(_loc2_);
      }
      
      public function getSignInVos() : Array
      {
         var _loc1_:Array = getConfigVosByKey("SignIn");
         Unify.arraySortByParam(_loc1_,"id");
         return _loc1_;
      }
      
      public function getMonsterNameById(param1:Number) : String
      {
         return MonsterProxy.getConfigById(param1).name;
      }
      
      public function getMazeGoodById(param1:Number) : MazeGoodsConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:Array = MazeDungeonManager.getIns().GetGoodsConfigs();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(MazeGoodsConfigVO(_loc2_[_loc3_]).id == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         throw new Error("MazeGoods.id=" + param1);
      }
      
      public function getMazeEventById(param1:Number) : MazeEventConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:Array = MazeDungeonManager.getIns().GetEventConfigs();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(MazeEventConfigVO(_loc2_[_loc3_]).id == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         throw new Error("MazeEvent.id=" + param1);
      }
      
      public function hasMazePropById(param1:Number) : Boolean
      {
         return MazeDungeonManager.getIns().GetPropConfigById(param1) != null;
      }
      
      public function getMazePropById(param1:Number) : MazePropConfigVO
      {
         return MazeDungeonManager.getIns().GetPropConfigById(param1);
      }
      
      public function get fairyTrainHelperVo() : FairyTrainHelperVo
      {
         return getConfigVoById(1,"FairyTrainHelper") as FairyTrainHelperVo;
      }
      
      public function getPropIdByCoinType(param1:String) : Number
      {
         var _loc2_:Object = this.getConfigData("ObjectType");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_.subType == param1)
            {
               return _loc3_.propId;
            }
         }
         return 101000002;
      }
      
      public function getNameByCoinType(param1:String) : String
      {
         var _loc2_:Object = this.getConfigData("ObjectType");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_.subType == param1)
            {
               return _loc3_.describe;
            }
         }
         return "货币";
      }
      
      public function getIsShowMoney(param1:String) : Boolean
      {
         var _loc2_:Object = this.getConfigData("ObjectType");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_.subType == param1)
            {
               return _loc3_.isShow == 1;
            }
         }
         return false;
      }
      
      public function getPetEvolveByPetId(param1:int) : Object
      {
         var _loc2_:Object = this.getConfigData("PetEvolve");
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_.petId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getDungeonTreasureShareByDungeonId(param1:Number) : DungeonTreasureShareVo
      {
         var _loc3_:int = 0;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("DungeonTreasureShare");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].shareDailyDungeonId.indexOf(param1) > -1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
   }
}

