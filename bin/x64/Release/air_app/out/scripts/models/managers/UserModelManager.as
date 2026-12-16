package models.managers
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.FormationsManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.UnionManager;
   import localfix.LocalDailyUI;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.constants.ResistType;
   import models.vo.ExpConfigVO;
   import models.vo.FixedUservo;
   import models.vo.MazeUserVO;
   import models.vo.PetUserVO;
   import models.vo.PlayerInfoVO;
   import models.vo.RecordVO;
   import models.vo.TownParam;
   import models.vo.UserVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetFacadeVo;
   import models.vo.pet.PetPerksVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class UserModelManager extends Singleton
   {
      
      public static const CharIds:Array = [[],[2001,2011,2021,2081,2091],[2002,2012,2022,2082,2092],[2003,2013,2023,2083,2093],[2004,2014,2024,2084,2094],[2005,2015,2025,2085,2095],[2006,2016,2026,2086,2096],[2007,2017,2027,2087,2097],[2008,2018,2028,2088,2098]];
      
      public static const Union_World_BossIds:Array = [2001,2002,2003,2004,2005,2006,2007,2008];
      
      private var _playerUserVo:UserVO;
      
      private var _lastPlayerUserVo:UserVO;
      
      private var _playInfo:PlayerInfoVO;
      
      private var _uservo:UserVO;
      
      private var _rootPlayInfo:PlayerInfoVO;
      
      public var lastRecordIndex:int = -1;
      
      public var serverTime:Number = 0;
      
      private var _currentSceneId:int = 1;
      
      private var _roleArr:Array = [2001,2011,2021,2081,2091,2002,2012,2022,2082,2092,2003,2013,2023,2083,2093,2004,2014,2024,2084,2094,2005,2015,2025,2085,2095,2006,2016,2026,2086,2096,2007,2017,2027,2087,2097,2008,2018,2028,2088,2098];
      
      private var _enterTowns:Vector.<TownParam> = new Vector.<TownParam>();
      
      private var _petStagePos:Vector2D;
      
      private var _roleSummons:Object = {};
      
      private var _townMapPos:Object = {};
      
      public function UserModelManager()
      {
         super();
         this._lastPlayerUserVo = new UserVO();
      }
      
      public static function getIns() : UserModelManager
      {
         return Singleton.getIns(UserModelManager);
      }
      
      public static function isBJPanShi(param1:int) : Boolean
      {
         return param1 == 2015 || param1 == 2085;
      }
      
      public static function isBJMengGong(param1:int) : Boolean
      {
         return param1 == 2025 || param1 == 2095;
      }
      
      public static function isYjYuFeng(param1:int) : Boolean
      {
         return param1 == 2014 || param1 == 2084;
      }
      
      public static function isLeiTing(param1:int) : Boolean
      {
         return param1 == 2027 || param1 == 2097;
      }
      
      public static function isYy(param1:int) : Boolean
      {
         return param1 == 2008 || param1 == 2018 || param1 == 2028 || param1 == 2088 || param1 == 2098;
      }
      
      public static function getRawCharId(param1:int) : int
      {
         var _loc2_:int = 2001;
         switch(param1)
         {
            case 2001:
            case 2011:
            case 2021:
            case 2081:
            case 2091:
               _loc2_ = 2001;
               break;
            case 2002:
            case 2012:
            case 2022:
            case 2082:
            case 2092:
               _loc2_ = 2002;
               break;
            case 2003:
            case 2013:
            case 2023:
            case 2083:
            case 2093:
               _loc2_ = 2003;
               break;
            case 2004:
            case 2014:
            case 2024:
            case 2084:
            case 2094:
               _loc2_ = 2004;
               break;
            case 2005:
            case 2015:
            case 2025:
            case 2085:
            case 2095:
               _loc2_ = 2005;
               break;
            case 2006:
            case 2016:
            case 2026:
            case 2086:
            case 2096:
               _loc2_ = 2006;
               break;
            case 2007:
            case 2017:
            case 2027:
            case 2087:
            case 2097:
               _loc2_ = 2007;
               break;
            case 2008:
            case 2018:
            case 2028:
            case 2088:
            case 2098:
               _loc2_ = 2008;
         }
         return _loc2_;
      }
      
      public static function isBL(param1:int) : Boolean
      {
         return [2007,2017,2027,2087,2097].indexOf(param1) > -1;
      }
      
      public function get currentSceneId() : int
      {
         return this.getCurretPlayerInfo().sceneId;
      }
      
      public function set currentSceneId(param1:int) : void
      {
         this.getCurretPlayerInfo().sceneId = param1;
      }
      
      public function get playerUserVo1() : UserVO
      {
         if(GameData.isTestLocal)
         {
            if(!_uservo)
            {
               _uservo = UserVO.getTest();
            }
            return _uservo;
         }
         return _playInfo.p1;
      }
      
      public function get playerUserVo2() : UserVO
      {
         if(!_playInfo)
         {
            return null;
         }
         return _playInfo.p2;
      }
      
      public function getCharName() : String
      {
         if(this._playerUserVo)
         {
            if(this._playerUserVo.charId == 2001 || this._playerUserVo.charId == 2002)
            {
               return "齐天";
            }
            if(this._playerUserVo.charId == 2003 || this._playerUserVo.charId == 2004)
            {
               return "三藏";
            }
            if(this._playerUserVo.charId == 2005 || this._playerUserVo.charId == 2006)
            {
               return "玉女";
            }
         }
         return "";
      }
      
      public function getNameByIsUnionServer(param1:String) : String
      {
         if(!param1)
         {
            return "";
         }
         var _loc2_:String = param1;
         if(_loc2_.indexOf(".") != -1)
         {
            _loc2_ = _loc2_.split(".")[1];
         }
         return _loc2_;
      }
      
      public function get lastPlayerUserVo() : UserVO
      {
         return _lastPlayerUserVo;
      }
      
      public function set lastPlayerUserVo(param1:UserVO) : void
      {
         _lastPlayerUserVo = param1;
      }
      
      public function init(param1:Object) : void
      {
         if(_rootPlayInfo == null)
         {
            _rootPlayInfo = new PlayerInfoVO();
            _rootPlayInfo.buildFromObject(param1);
         }
      }
      
      public function removeRootPlayInfo() : void
      {
         _rootPlayInfo = null;
      }
      
      public function getRootPlayInfo() : PlayerInfoVO
      {
         return _rootPlayInfo;
      }
      
      public function getRecord() : Vector.<RecordVO>
      {
         return _rootPlayInfo.records;
      }
      
      public function removeRecordByIndex(param1:int) : void
      {
         var _loc2_:RecordVO = _rootPlayInfo.records[param1];
         _loc2_.active = 0;
         _loc2_.p1 = null;
         _loc2_.p2 = null;
      }
      
      public function setCurretPlayerInfo(param1:PlayerInfoVO) : void
      {
         _playInfo = param1;
      }
      
      public function getCurretPlayerInfo() : PlayerInfoVO
      {
         return _playInfo;
      }
      
      public function addExp(param1:Number, param2:int = 0, param3:int = 0, param4:String = null) : void
      {
         var _loc6_:int = 0;
         var _loc5_:UserVO = _playInfo["p1"];
         add1Exp(_loc5_,param1,param2,param3,param4);
         _loc5_ = playerUserVo2;
         if(_loc5_)
         {
            add1Exp(_loc5_,param1,param2,param3,param4);
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isOut == false)
         {
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
            {
               _loc6_ = 0;
               while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc5_ = GameFrame.battleModelManager.levelInfo.users[_loc6_] as UserVO;
                  if(_loc5_)
                  {
                     add1Exp(_loc5_,param1,param2,param3);
                  }
                  _loc6_++;
               }
            }
         }
      }
      
      public function addFightPetExp(param1:Number, param2:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:UserVO = null;
         var _loc4_:PetUserVO = null;
         var _loc6_:PetUserVO = PetModelManamger.getIns().getMyFight(param2);
         if(_loc6_)
         {
            _loc3_ = canAddPetExp(_loc6_,param2,param1);
            if(_loc3_)
            {
               _loc5_ = this.playerUserVo1;
               if(param2 == 2)
               {
                  _loc5_ = this.playerUserVo2;
               }
               _loc6_.updateExp2(param1,_loc5_.level);
            }
            _loc4_ = _loc6_.horseUserVo;
            if(_loc4_)
            {
               _loc3_ = canAddPetExp(_loc4_,param2,param1);
               if(_loc3_)
               {
                  _loc4_.updateExp2(param1,_loc5_.level);
               }
            }
         }
      }
      
      private function add1Exp(param1:UserVO, param2:Number, param3:int = 0, param4:int = 0, param5:String = null) : void
      {
         var _loc6_:Boolean = false;
         _loc6_ = canAddExp(param1);
         if(_loc6_)
         {
            param1.updateExp(param2);
         }
         if(param5 == "task")
         {
            return;
         }
      }
      
      private function canAddPetExp(param1:UserVOBase, param2:int, param3:Number) : Boolean
      {
         var _loc4_:UserVO = this.playerUserVo1;
         if(param2 == 2)
         {
            _loc4_ = this.playerUserVo2;
         }
         if(param1.level > _loc4_.level)
         {
            return false;
         }
         return true;
      }
      
      private function canAddExp(param1:UserVOBase) : Boolean
      {
         if(param1.level >= CommonConfig.levelMax)
         {
            return false;
         }
         return true;
      }
      
      public function updateMoney(param1:String, param2:Number, param3:int) : void
      {
         param2 *= param3;
         switch(param1)
         {
            case "unionMoney":
               UnionManager.getIns().updateUnionMoney(param2);
               break;
            case "dailyTaskMoney":
               DailyTaskManager.getIns().updateDailyTaskMoney(param2);
               break;
            case "haloMoney":
               HaloManager.getIns().updateHaloMoney(param2);
               break;
            case "baoquan":
               RechargeManager.getIns().updateBaoQuan(param2);
               break;
            case "chapterEnergy":
               ChapterRoleManager.getIns().updateEnergy(param2);
               break;
            case "spirit":
               _playInfo.spirit += param2;
               break;
            case "ticket":
               _playInfo.pointTicket += param2;
               break;
            case "arenaMoney":
               _playInfo.arenaMoney += param2;
               break;
            case "petArenaMoney":
               _playInfo.petArenaMoney += param2;
               break;
            case "petBtlMoney":
               _playInfo.petBtlM += param2;
               break;
            case "energy":
               _playInfo.energy += param2;
               break;
            case "fairyMoney":
               _playInfo.fairyMoney += param2;
               break;
            case "rechargeMoney":
               _playInfo.rechargeMoney += param2;
               break;
            case "rechargeMoney2":
               _playInfo.rechargeMoney2 += param2;
               break;
            case "yuanxiaoMoney":
               _playInfo.yuanxiaoMoney += param2;
               break;
            case "workersMoney":
               _playInfo.workersMoney += param2;
               break;
            case "teacherMoney":
               _playInfo.teacherMoney += param2;
               break;
            case "studentMoney":
               _playInfo.studentMoney += param2;
               break;
            case "yuanbao":
               _playInfo.yuanbao += param2;
               break;
            case "sweepEnergy":
               _playInfo.sweepEnergy += param2;
               break;
            case "trialStone":
               _playInfo.trialStone += param2;
               break;
            case "jingshu":
               _playInfo.jingshu += param2;
               break;
            case "lingyu":
               _playInfo.lingyu += param2;
               break;
            case "gutou":
               _playInfo.gutou += param2;
               break;
            case "quxiefu":
               _playInfo.quxiefu += param2;
               break;
            case "petLeitaiPoint":
               _playInfo.petLeitaiPoint += param2;
               break;
            case "petJingcaiPoint":
               _playInfo.petJingcaiPoint += param2;
               break;
            case "achievementPoints":
               _playInfo.achievementPoints += param2;
         }
      }
      
      public function set totalSpirit(param1:Number) : void
      {
         _playInfo.spirit = param1;
      }
      
      public function getNextLevelExp(param1:int) : Number
      {
         var _loc2_:ExpConfigVO = getExpConfig(param1);
         return _loc2_.upgradeEXP;
      }
      
      public function getExpConfig(param1:int) : ExpConfigVO
      {
         return ItemVoManager.getIns().getConfigVoById(param1,"EXP") as ExpConfigVO;
      }
      
      public function getMaxPlayerLevel() : int
      {
         var _loc1_:int = 0;
         if(GameData.isTestLocal)
         {
            return 100;
         }
         if(_playInfo.pMode == 1)
         {
            return playerUserVo1.level;
         }
         return int(Math.max(playerUserVo1.level,playerUserVo2.level));
      }
      
      public function onStart() : void
      {
      }
      
      public function checkIsMeChar(param1:int) : Boolean
      {
         if(playerUserVo1.charId == param1)
         {
            return true;
         }
         if(playerUserVo2 && playerUserVo2.charId == param1)
         {
            return true;
         }
         return false;
      }
      
      public function checkMoney(param1:Number, param2:Boolean = true) : Boolean
      {
         if(param1 > getCurretPlayerInfo().pointTicket)
         {
            if(param2)
            {
            }
            return false;
         }
         return true;
      }
      
      public function hasEnoughSpirite(param1:Number, param2:Boolean = true) : Boolean
      {
         if(param1 > getCurretPlayerInfo().spirit)
         {
            if(param2)
            {
               CreateComponent.createAutoWarnBar(null,3,37);
            }
            return false;
         }
         return true;
      }
      
      public function getUseItemNum(param1:Number) : int
      {
         var _loc2_:* = undefined;
         var _loc3_:int = BagModelManager.getIns().getUseItemNumById(param1);
         if(_loc3_ == 0)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVoById(param1);
            if(_loc2_ && _loc2_.propType == 2100)
            {
               _loc3_ = 2147483647;
            }
         }
         return _loc3_;
      }
      
      public function isMe(param1:UserVO) : Boolean
      {
         if(param1.Id == playerUserVo1.Id)
         {
            return true;
         }
         if(playerUserVo2 && param1.Id == playerUserVo2.Id)
         {
            return true;
         }
         return false;
      }
      
      public function isRole(param1:int) : Boolean
      {
         return _roleArr.indexOf(param1) > -1;
      }
      
      public function isRoleSummon(param1:int) : Boolean
      {
         var _loc2_:Object = null;
         if(this._roleSummons[param1] != 1)
         {
            _loc2_ = ManModelManager.getIns().getRoleJsonById(param1);
            if(_loc2_)
            {
               if(!isRole(param1))
               {
                  this._roleSummons[param1] = 1;
                  return true;
               }
            }
            return false;
         }
         return true;
      }
      
      public function updatePet() : void
      {
      }
      
      public function updateHorse() : void
      {
      }
      
      public function getProfessionCharId(param1:int) : int
      {
         return param1 + 5;
      }
      
      public function getCanEnterLevel(param1:LevelConfigVO, param2:Boolean, param3:Boolean = false) : Boolean
      {
         var _loc12_:int = LocalDailyUI.nativeAllowed(param1.id);
         if(_loc12_ != -1)
         {
            return _loc12_ == 1;
         }
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:LevelConfigVO = null;
         var _loc6_:LevelRecordVO = null;
         var _loc10_:Number = Number(NaN);
         var _loc4_:int = getMaxPlayerLevel();
         if(param1.isChapter())
         {
            _loc4_ = ChapterRoleManager.getIns().getMaxPlayerLevel();
         }
         if(_loc4_ < param1.needLevel)
         {
            if(param2)
            {
               Debug.Log("需等级" + param1.needLevel + "!");
               if(param3)
               {
                  CreateComponent.createAutoWarnBar("需等级" + param1.needLevel + "!");
               }
            }
            return false;
         }
         if(param1.consume_type == "-1" && param1.dailyCountMax > 0 && LevelModelManager.getIns().getRecordById(param1.id).dailyCount >= param1.dailyCountMax)
         {
            if(param2)
            {
               Debug.Log("每日次数用尽！");
               if(param3)
               {
                  CreateComponent.createAutoWarnBar("",3,184);
               }
            }
            return false;
         }
         var _loc5_:Boolean = this.getHasEnoughConsume(param1);
         if(!_loc5_)
         {
            return _loc5_;
         }
         var _loc7_:Array = param1.prevId.split(";");
         _loc11_ = 0;
         while(_loc11_ < _loc7_.length)
         {
            _loc7_[_loc11_] = int(_loc7_[_loc11_]);
            _loc11_++;
         }
         if(_loc7_[0] != -1)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc9_ = LevelModelManager.getIns().getLevelByID(_loc7_[_loc8_]);
               if(!_loc9_)
               {
                  throw new NullError("getLevelByID=" + _loc7_[_loc8_]);
               }
               _loc6_ = LevelModelManager.getIns().getRecordById(_loc9_.id);
               _loc10_ = 0;
               if(_loc6_)
               {
                  _loc10_ = _loc6_.passNum;
               }
               if(_loc10_ < 1)
               {
                  if(param2)
                  {
                     SimpleTextLog.getIns().log2("" + _loc9_.name + "未通过，无法进入" + param1.name + "");
                  }
                  return false;
               }
               _loc8_++;
            }
         }
         return true;
      }
      
      public function getHasEnoughConsume(param1:LevelConfigVO) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Array = param1.consume_type.split(";");
         var _loc4_:Array = param1.consume_subType.split(";");
         var _loc5_:Array = param1.consume_count.split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc6_];
            if(_loc3_ == "item" && this.getUseItemNum(Number(_loc4_[_loc6_])) < Number(_loc5_[_loc6_]))
            {
               SimpleTextLog.getIns().log2("道具不足：",Number(_loc4_[_loc6_]));
               return false;
            }
            _loc6_++;
         }
         return true;
      }
      
      public function getHasEnoughBag(param1:Number, param2:Function) : Boolean
      {
         var _loc3_:int = 0;
         var _loc8_:String = null;
         var _loc5_:Object = null;
         var _loc10_:int = 0;
         var _loc7_:String = null;
         var _loc9_:String = null;
         var _loc11_:WarnBar = null;
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(_loc6_.HasbagLimit())
         {
            _loc3_ = 2;
            _loc8_ = "【装备】";
            _loc5_ = _loc6_.getbagLimit();
            for each(var _loc4_:Object in _loc5_)
            {
               _loc10_ = int(_loc4_.needNum);
               _loc7_ = _loc4_.type;
               if(_loc10_ > BagModelManager.getIns().getBagEmpty(_loc7_))
               {
                  _loc3_ = _loc10_;
                  _loc8_ = "【" + _loc4_.name + "】";
                  _loc9_ = ItemVoManager.getIns().getTipIdAndReplaces(303,"num",[_loc8_,_loc3_]);
                  _loc11_ = CreateComponent.createWarnBar(_loc9_,0,false,true);
                  _loc11_.otherData = param2;
                  _loc11_.newAddEventListener("sure",onWarnBar);
                  return false;
               }
            }
         }
         return true;
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWarnBar);
         if(_loc2_.otherData)
         {
            _loc2_.otherData.call();
         }
         ApplicationFacade.getInstance().sendNotification("CLOSE_MODULE");
      }
      
      public function BuildUserVoByObject(param1:Object, param2:int, param3:Number, param4:String, param5:int, param6:String, param7:Boolean = false, param8:Boolean = false, param9:Boolean = false, param10:Object = null) : UserVO
      {
         var _loc15_:RoleConfigVO;
         var _loc27_:String;
         var _loc30_:String;
         var _loc31_:Number;
         var _loc18_:String;
         var _loc33_:String;
         var _loc32_:Number;
         var _loc20_:String;
         var _loc28_:String;
         var _loc12_:String;
         var _loc19_:String;
         var _loc17_:UserVO = null;
         var _loc21_:int = 0;
         var _loc16_:String = null;
         var _loc13_:int = 0;
         var _loc23_:Number = Number(NaN);
         var _loc25_:String = null;
         var _loc14_:PetPerksVo = null;
         _loc13_ = 0;
         _loc23_ = Number(NaN);
         var _loc22_:PetFacadeVo = null;
         var _loc11_:String = null;
         var _loc26_:SkillConfigVO = null;
         var _loc24_:Number = Number(NaN);
         _loc24_ = Number(NaN);
         _loc26_ = null;
         if(param4 == "role")
         {
            if(param7)
            {
               _loc17_ = new FixedUservo();
            }
            else if(param9)
            {
               _loc17_ = new MazeUserVO();
            }
            else
            {
               _loc17_ = new UserVO();
            }
         }
         else if(param4 == "pet" || param4 == "horse")
         {
            _loc17_ = new PetUserVO();
         }
         if(param1.hasOwnProperty("hpMax"))
         {
            param1.hpMax = Math.round(param1.hpMax);
            param1.hp = param1.hpMax;
         }
         if(param1.hasOwnProperty("reHP"))
         {
            param1.reHP = Math.round(param1.reHP);
         }
         if(param1.hasOwnProperty("atk"))
         {
            param1.atk = Math.round(param1.atk);
         }
         if(param1.hasOwnProperty("phyDef"))
         {
            param1.phyDef = Math.round(param1.phyDef);
         }
         _loc17_.buildFromObject(param1);
         _loc17_.xpMax = CommonConfig.xpMax;
         if(param1.hasOwnProperty("petEXP"))
         {
            if(param4 == "pet")
            {
               _loc17_.exp = param1.petEXP;
            }
         }
         if(param3 == UserModelManager.getIns().getCurretPlayerInfo().uid)
         {
            _loc17_.isMe = true;
         }
         _loc15_ = ManModelManager.getIns().getManById(_loc17_.charId,true,param10 && param10.petcg);
         _loc17_.configVo = _loc15_;
         _loc17_.enduranceMax = _loc15_.enduranceMax;
         _loc17_.reEndurance = _loc15_.reEndurance;
         _loc17_.reduceEndurance = _loc15_.reduceEndurance;
         if(param1.pMode == 2)
         {
            _loc17_.is2p = true;
         }
         _loc17_.keyBoard = new KeySetVO();
         _loc17_.campId = param2;
         _loc17_.userId = param3;
         _loc17_.ps = param5;
         _loc17_.teamPs = param5;
         _loc17_.type = param4;
         _loc17_.name = param6 || "";
         _loc17_.name = Unify.getSimpleString(_loc17_.name,_loc17_.name.length,"...",true);
         if(param4 == "pet" || param4 == "horse")
         {
            _loc17_.name = param1.name;
            if(param1.nickName != null && param1.nickName != "")
            {
               _loc17_.name = Unify.getSimpleString(param1.nickName);
            }
            _loc17_.cloneResist(_loc15_);
         }
         _loc21_ = 0;
         while(_loc21_ < ActionState.ATTACK_NAMES.length)
         {
            _loc16_ = ActionState.ATTACK_NAMES[_loc21_];
            if(_loc15_.hasOwnProperty(_loc16_))
            {
               _loc17_.setTakeSkill(_loc15_[_loc16_],-1,_loc16_);
            }
            _loc21_++;
         }
         _loc17_.setTakeSkill(_loc15_["protectSkill"],-1,"protect");
         if(param1.skill == null)
         {
            return _loc17_;
         }
         if(param4 == "pet" || param4 == "horse")
         {
            if(param1.skill)
            {
               PetUserVO(_loc17_).setPassivitySkill(param1.skill.passivity);
            }
            if(param1.petPerks)
            {
               _loc13_ = 0;
               while(_loc13_ < ResistType.Types.length)
               {
                  for(_loc27_ in param1.petPerks)
                  {
                     if(_loc27_ == ResistType.Types[_loc13_])
                     {
                        try
                        {
                           _loc23_ = 1;
                           if(param10 && param10.resistRatio)
                           {
                              _loc23_ = Number(param10.resistRatio);
                           }
                           _loc30_ = _loc27_;
                           _loc31_ = _loc17_[_loc30_] + param1.petPerks[_loc27_] * _loc23_;
                           _loc17_[_loc30_] = _loc31_;
                        }
                        catch(error:Error)
                        {
                        }
                        break;
                     }
                  }
                  _loc13_++;
               }
            }
            else if(param1.skill.passivity)
            {
               for(_loc18_ in param1.skill.passivity)
               {
                  _loc25_ = _loc18_ + "_" + param1.skill.passivity[_loc18_];
                  _loc14_ = PetHorseManager.getIns().getSkillVoById(_loc25_) as PetPerksVo;
                  if(_loc14_)
                  {
                     _loc13_ = 0;
                     while(_loc13_ < ResistType.Types.length)
                     {
                        if(_loc14_.attributeT1 == ResistType.Types[_loc13_])
                        {
                           try
                           {
                              if(_loc17_[_loc14_.attributeT1] == undefined)
                              {
                                 _loc17_[_loc14_.attributeT1] = 0;
                              }
                              _loc23_ = 1;
                              if(param10 && param10.resistRatio)
                              {
                                 _loc23_ = Number(param10.resistRatio);
                              }
                              _loc33_ = _loc14_.attributeT1;
                              _loc32_ = _loc17_[_loc33_] + Math.round((_loc14_.attributeV1 + _loc14_.boneValue * param1.bone) * _loc23_);
                              _loc17_[_loc33_] = _loc32_;
                           }
                           catch(error:Error)
                           {
                           }
                           break;
                        }
                        _loc13_++;
                     }
                  }
               }
            }
            if(param1.facadeId > 0 && param8)
            {
               _loc22_ = Unify.vo(param1.facadeId,"PetFacade") as PetFacadeVo;
               _loc17_.hpMax += _loc22_.hpMax;
               _loc17_.atk += _loc22_.atk;
               _loc17_.hit += _loc22_.hit;
               _loc17_.critical += _loc22_.critical;
               _loc17_.lucky += _loc22_.lucky;
               _loc17_.reHP += _loc22_.reHP;
               _loc17_.phyDef += _loc22_.phyDef;
               _loc17_.dodge += _loc22_.dodge;
               _loc17_.toughness += _loc22_.toughness;
               _loc17_.guardian += _loc22_.guardian;
            }
         }
         for(_loc11_ in _loc17_.configVo.skills)
         {
            _loc26_ = _loc17_.configVo.skills[_loc11_];
            _loc26_.level = 0;
            if(_loc11_.indexOf("ttack") > -1)
            {
               _loc26_.level = 1;
            }
            if(param6 == "pet")
            {
               for(_loc20_ in param1.skill.pet)
               {
                  param1.skill[_loc20_] = param1.skill.pet[_loc20_];
               }
               if(param1.aoyiSkill)
               {
                  for(_loc20_ in param1.aoyiSkill.pet)
                  {
                     param1.skill[_loc20_] = param1.aoyiSkill.pet[_loc20_];
                  }
               }
            }
            else if(param6 == "horse")
            {
               for(_loc28_ in param1.skill.horse)
               {
                  param1.skill[_loc28_] = param1.skill.horse[_loc28_];
               }
               if(param1.aoyiSkill)
               {
                  for(_loc28_ in param1.aoyiSkill.horse)
                  {
                     param1.skill[_loc28_] = param1.aoyiSkill.horse[_loc28_];
                  }
               }
            }
            for(_loc12_ in param1.skill)
            {
               if(_loc26_.id == Number(_loc12_))
               {
                  _loc26_.level = param1.skill[_loc12_];
                  if(param6 == "pet" || param6 == "horse")
                  {
                     _loc17_.setTakeSkill(_loc26_.id,-1,_loc26_.actionName);
                  }
               }
            }
            if(param8)
            {
               _loc17_.setTakeSkill(_loc26_.id,-1,_loc26_.actionName);
            }
         }
         if(param1.hasOwnProperty("keyboard"))
         {
            if(param8 == false)
            {
               for(_loc19_ in param1.keyboard)
               {
                  _loc24_ = Number(param1.keyboard[_loc19_]);
                  if(SkillModelManager.getIns().getSkillConfigVOByID(_loc24_))
                  {
                     _loc17_.setTakeSkill(_loc24_,-1,_loc19_);
                  }
                  else
                  {
                     _loc17_.setTakeSkill(-1,_loc24_,_loc19_);
                  }
               }
            }
            else
            {
               for(_loc19_ in param1.keyboard)
               {
                  _loc24_ = Number(param1.keyboard[_loc19_]);
                  _loc26_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc24_);
                  if(_loc26_ && _loc26_.actionName && _loc26_.actionName.indexOf(ActionState.SkillPassive) > -1)
                  {
                     _loc17_.setTakeSkill(_loc24_,-1,ActionState.SkillPassive);
                  }
               }
            }
         }
         _loc17_.updateKey();
         _loc17_.initEquipment(param1);
         if(param4 == "role")
         {
            ApplicationFacade.getInstance().sendNotification(Const.CMD_FASHION_SUIT,{"userVo":_loc17_});
         }
         _loc17_.updateAllSkill(param1.skill);
         _loc17_.updateProperty();
         if(param1.hasOwnProperty("formation"))
         {
            FormationsManager.getIns().addPersonItemVo(param1,_loc17_);
         }
         if(param1.hasOwnProperty("halo"))
         {
            HaloManager.getIns().addPersonItemVo(param1,_loc17_);
            _loc17_.haloId = param1.halo.body;
            _loc17_.haloFacadeId = HaloManager.getHaloFacade(_loc17_.haloId,param1.halo);
         }
         _loc17_.secretSkill = {};
         if(param1.hasOwnProperty("secretSkill"))
         {
            _loc17_.updateSecretSkill(param1.secretSkill);
         }
         return _loc17_;
      }
      
      public function updateUserVoByObject(param1:Object, param2:UserVO, param3:String = null, param4:String = null, param5:Boolean = false) : UserVO
      {
         var _loc12_:RoleConfigVO;
         var _loc14_:String;
         var _loc10_:String;
         var _loc15_:String;
         var _loc8_:String;
         var _loc11_:int = 0;
         var _loc7_:String = null;
         var _loc9_:int = 0;
         var _loc6_:String = null;
         var _loc13_:SkillConfigVO = null;
         if(param1.hasOwnProperty("hpMax"))
         {
            param1.hpMax = Math.round(param1.hpMax);
         }
         if(param1.hasOwnProperty("reHP"))
         {
            param1.reHP = Math.round(param1.reHP);
         }
         if(param1.hasOwnProperty("atk"))
         {
            param1.atk = Math.round(param1.atk);
         }
         if(param1.hasOwnProperty("phyDef"))
         {
            param1.phyDef = Math.round(param1.phyDef);
         }
         param2.buildFromObject(param1);
         _loc12_ = param2.configVo as RoleConfigVO;
         if(param4 != "AC_switch")
         {
            if(param4 != "AC_upgradeSKill")
            {
               if(!param5)
               {
                  _loc12_ = ManModelManager.getIns().getManById(param2.charId,true);
                  param2.configVo = _loc12_;
               }
            }
         }
         if(param3 == "pet" || param3 == "horse")
         {
            param2.name = param1.name;
            if(param1.nickName != null && param1.nickName != "")
            {
               param2.name = Unify.getSimpleString(param1.nickName);
            }
            param2.type = param3;
         }
         _loc11_ = 0;
         while(_loc11_ < ActionState.ATTACK_NAMES.length)
         {
            _loc7_ = ActionState.ATTACK_NAMES[_loc11_];
            if(_loc12_.hasOwnProperty(_loc7_))
            {
               param2.setTakeSkill(_loc12_[_loc7_],-1,_loc7_);
            }
            _loc11_++;
         }
         param2.setTakeSkill(_loc12_["protectSkill"],-1,"protect");
         if(param3 == "pet" || param3 == "horse")
         {
            PetUserVO(param2).setPassivitySkill(param1.skill.passivity);
            if(param1.petPerks)
            {
               _loc9_ = 0;
               while(_loc9_ < ResistType.Types.length)
               {
                  for(_loc14_ in param1.petPerks)
                  {
                     if(_loc14_ == ResistType.Types[_loc9_])
                     {
                        try
                        {
                           param2[_loc14_] = param1.petPerks[_loc14_];
                        }
                        catch(error:Error)
                        {
                        }
                        break;
                     }
                  }
                  _loc9_++;
               }
            }
         }
         for(_loc6_ in param2.configVo.skills)
         {
            _loc13_ = param2.configVo.skills[_loc6_];
            _loc13_.level = 0;
            if(_loc6_.indexOf("ttack") > -1)
            {
               _loc13_.level = 1;
            }
            if(param3 == "pet")
            {
               for(_loc10_ in param1.skill.pet)
               {
                  param1.skill[_loc10_] = param1.skill.pet[_loc10_];
               }
               if(param1.aoyiSkill)
               {
                  for(_loc10_ in param1.aoyiSkill.pet)
                  {
                     param1.skill[_loc10_] = param1.aoyiSkill.pet[_loc10_];
                  }
               }
            }
            else if(param3 == "horse")
            {
               for(_loc15_ in param1.skill.horse)
               {
                  param1.skill[_loc15_] = param1.skill.horse[_loc15_];
               }
               if(param1.aoyiSkill)
               {
                  for(_loc10_ in param1.aoyiSkill.horse)
                  {
                     param1.skill[_loc10_] = param1.aoyiSkill.horse[_loc10_];
                  }
               }
            }
            for(_loc8_ in param1.skill)
            {
               if(_loc13_.id == Number(_loc8_))
               {
                  _loc13_.level = param1.skill[_loc8_];
                  if(param3 == "pet" || param3 == "horse")
                  {
                     param2.setTakeSkill(_loc13_.id,-1,_loc13_.actionName);
                  }
               }
            }
         }
         if(param1.hasOwnProperty("petEXP"))
         {
            if(param3 == "pet" || param3 == "horse")
            {
               param2.exp = param1.petEXP;
            }
         }
         param2.initEquipment(param1);
         param2.updateAllSkill(param1.skill);
         param2.updateProperty();
         if(param3 == "horse")
         {
            ApplicationFacade.getInstance().sendNotification(Const.NF_CHANGE_SKILL,param2);
            if(param4 == "AC_upgrade" && param2 is PetUserVO)
            {
               PetUserVO(param2).onLevelUpAtBattle();
            }
         }
         return param2;
      }
      
      public function updateUserVoDefaultSKillByObject(param1:Object, param2:UserVO, param3:String = null) : void
      {
         var _loc4_:String = null;
         var _loc6_:SkillConfigVO = null;
         if(param1.aoyiSkill)
         {
            for(var _loc7_:String in param1.aoyiSkill.pet)
            {
               param1.skill[_loc7_] = param1.aoyiSkill.pet[_loc7_];
            }
            for(_loc7_ in param1.aoyiSkill.horse)
            {
               param1.skill[_loc7_] = param1.aoyiSkill.horse[_loc7_];
            }
         }
         for(_loc4_ in param2.configVo.skills)
         {
            _loc6_ = param2.configVo.skills[_loc4_];
            for(var _loc5_:String in param1.skill)
            {
               if(_loc6_.id == Number(_loc5_))
               {
                  _loc6_.level = param1.skill[_loc5_];
                  if(_loc6_.actionName && _loc6_.level > 0)
                  {
                     if(_loc6_.actionName.indexOf("skillXp") > -1)
                     {
                        param2.setTakeSkill(_loc6_.id,-1,"skillXp");
                     }
                     else if(_loc6_.actionName.indexOf(ActionState.SkillPassive) > -1)
                     {
                        param2.setTakeSkill(_loc6_.id,-1,ActionState.SkillPassive);
                     }
                     else
                     {
                        param2.setTakeSkill(_loc6_.id,-1,_loc6_.actionName);
                     }
                  }
               }
            }
         }
      }
      
      public function getLastRecord() : RecordVO
      {
         if(lastRecordIndex != -1)
         {
            return _rootPlayInfo.records[lastRecordIndex];
         }
         return null;
      }
      
      public function getLastEnterTown() : TownParam
      {
         var _loc1_:TownParam = null;
         if(_enterTowns.length > 0)
         {
            _loc1_ = _enterTowns[_enterTowns.length - 1];
         }
         return _loc1_;
      }
      
      public function enterTown(param1:TownParam) : void
      {
         _enterTowns.push(param1);
      }
      
      public function getXFFull() : Boolean
      {
         return false;
      }
      
      public function getRoleName(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 2001:
            case 2011:
            case 2021:
               _loc2_ = "孙悟空";
               break;
            case 2002:
            case 2012:
            case 2022:
               _loc2_ = "唐僧";
               break;
            case 2003:
            case 2013:
            case 2023:
               _loc2_ = "小龙女";
         }
         return _loc2_;
      }
      
      public function hasEquipOnBody() : Boolean
      {
         if(!playerUserVo1.equipments)
         {
            return false;
         }
         return Boolean(playerUserVo1.equipments.helmet) || Boolean(playerUserVo1.equipments.armor) || Boolean(playerUserVo1.equipments.weapon) || Boolean(playerUserVo1.equipments.fashionArmor) || Boolean(playerUserVo1.equipments.fashionHelmet) || Boolean(playerUserVo1.equipments.fashionWeapon);
      }
      
      public function getPlayerHorses() : GameObject
      {
         var _loc1_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("horse");
         if(_loc1_.length > 0)
         {
            return _loc1_[0];
         }
         return null;
      }
      
      public function JoinBattle(param1:int, param2:Boolean) : UserVOBase
      {
         if(this.playerUserVo1 && param1 == 1)
         {
            this.playerUserVo1.isNotJoinBattle = !param2;
            if(this.playerUserVo1.isNotJoinBattle)
            {
               this.playerUserVo1.delKey2();
            }
            return this.playerUserVo1;
         }
         if(this.playerUserVo2 && param1 == 2)
         {
            this.playerUserVo2.isNotJoinBattle = !param2;
            if(this.playerUserVo2.isNotJoinBattle)
            {
               this.playerUserVo2.delKey2();
            }
            return this.playerUserVo2;
         }
         return null;
      }
      
      public function getCurrPlayerEquipIds(param1:UserVO, param2:int = -1) : Object
      {
         var _loc3_:FashionVo = null;
         var _loc7_:int = 0;
         var _loc20_:* = null;
         var _loc5_:Array = [];
         var _loc15_:Object = {};
         var _loc13_:int = -1;
         var _loc16_:int = -1;
         var _loc17_:int = -1;
         var _loc9_:int = -1;
         var _loc6_:int = -1;
         var _loc8_:int = -1;
         var _loc19_:int = -1;
         var _loc14_:int = -1;
         var _loc12_:int = -1;
         var _loc18_:int = -1;
         var _loc10_:Number = 0;
         var _loc4_:Number = -1;
         var _zm5BaseArmor:int = -1;
         var _zm5BaseHelmet:int = -1;
         var _zm5BaseWeapon:int = -1;
         if(param2 != -1)
         {
            param1 = this.playerUserVo1;
            if(param2 == 2)
            {
               param1 = this.playerUserVo2;
            }
         }
         if(param1 && UserVO(param1).equipments)
         {
            if(UserVO(param1).equipments.armor)
            {
               _loc13_ = UserVO(param1).equipments.armor.resourceId;
            }
            if(UserVO(param1).equipments.helmet)
            {
               _loc9_ = UserVO(param1).equipments.helmet.resourceId;
            }
            if(UserVO(param1).equipments.weapon)
            {
               _loc19_ = UserVO(param1).equipments.weapon.resourceId;
            }
            if(UserVO(param1).equipments.wing)
            {
               _loc18_ = UserVO(param1).equipments.wing.id;
               _loc10_ = UserVO(param1).equipments.wing.wingFacade;
            }
            _zm5BaseArmor = _loc13_;
            _zm5BaseHelmet = _loc9_;
            _zm5BaseWeapon = _loc19_;
            if(UserVO(param1).equipments.fashionWeapon)
            {
               _loc14_ = UserVO(param1).equipments.fashionWeapon.resourceId;
               _loc3_ = ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.fashionWeapon.id,"Fashion") as FashionVo;
               _loc5_.push(_loc3_.originalFashionId);
            }
            if(UserVO(param1).equipments.fashionArmor)
            {
               _loc16_ = UserVO(param1).equipments.fashionArmor.resourceId;
               _loc3_ = ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.fashionArmor.id,"Fashion") as FashionVo;
               _loc5_.push(_loc3_.originalFashionId);
            }
            if(UserVO(param1).equipments.fashionHelmet)
            {
               _loc6_ = UserVO(param1).equipments.fashionHelmet.resourceId;
               _loc3_ = ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.fashionHelmet.id,"Fashion") as FashionVo;
               _loc5_.push(_loc3_.originalFashionId);
            }
            _loc7_ = 0;
            while(_loc7_ < 3)
            {
               if(!_loc5_[_loc7_] || param1.showFashion != 1)
               {
                  _loc5_[_loc7_] = -1;
               }
               _loc7_++;
            }
            if(UserVO(param1).equipments.wardRobeWeapon > -1)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(param1.equipments.wardRobeWeapon,"Fashion") as FashionVo;
               if(_loc3_)
               {
                  _loc5_[2] = _loc3_.originalFashionId;
               }
               else
               {
                  _loc5_[2] = -1;
               }
               _loc12_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.wardRobeWeapon)).resourceId;
            }
            if(UserVO(param1).equipments.wardRobeArmor > -1)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(param1.equipments.wardRobeArmor,"Fashion") as FashionVo;
               if(_loc3_)
               {
                  _loc5_[0] = _loc3_.originalFashionId;
               }
               else
               {
                  _loc5_[0] = -1;
               }
               _loc17_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.wardRobeArmor)).resourceId;
            }
            if(UserVO(param1).equipments.wardRobeHelmet > -1)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(param1.equipments.wardRobeHelmet,"Fashion") as FashionVo;
               if(_loc3_)
               {
                  _loc5_[1] = _loc3_.originalFashionId;
               }
               else
               {
                  _loc5_[1] = -1;
               }
               _loc8_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.wardRobeHelmet)).resourceId;
            }
            if(UserVO(param1).equipments.wardRobeWing > -1)
            {
               _loc4_ = UserVO(param1).equipments.wardRobeWing;
            }
         }
         var _loc11_:int = -1;
         if(UserVO(param1).showFashion)
         {
            _loc11_ = _loc13_;
            if(_loc16_ != -1)
            {
               _loc11_ = _loc16_;
            }
            _loc13_ = _loc11_;
            _loc11_ = _loc9_;
            if(_loc6_ != -1)
            {
               _loc11_ = _loc6_;
            }
            _loc9_ = _loc11_;
            _loc11_ = _loc19_;
            if(_loc14_ != -1)
            {
               _loc11_ = _loc14_;
            }
            _loc19_ = _loc11_;
         }
         if(_loc17_ != -1)
         {
            _loc13_ = _loc17_;
         }
         if(_loc8_ != -1)
         {
            _loc9_ = _loc8_;
         }
         if(_loc12_ != -1)
         {
            _loc19_ = _loc12_;
         }
         if(UserVO(param1).showWing == false)
         {
            _loc18_ = -1;
         }
         if(_loc4_ > 0)
         {
            _loc18_ = 150010001;
            _loc10_ = _loc4_;
         }
         _loc15_.yrid1 = _loc13_;
         _loc15_.mrid1 = _loc9_;
         _loc15_.wrid1 = _loc19_;
         _loc15_.wing1 = _loc18_;
         _loc15_.wingFaceId = _loc10_;
         _loc15_.fashionIds = _loc5_;
         return _loc15_;
      }
      
      public function clearPetForestPos() : void
      {
         setPetForestPos(null);
      }
      
      public function setPetForestPos(param1:Vector2D) : void
      {
         this._petStagePos = param1;
      }
      
      public function getPetForestPos() : Vector2D
      {
         return this._petStagePos;
      }
      
      public function clearTownMapPos() : void
      {
         for(var _loc1_ in _townMapPos)
         {
            delete _townMapPos[_loc1_];
         }
      }
      
      public function setTownMapPos(param1:int, param2:int, param3:int) : void
      {
         _townMapPos[param1] = {"pos":[param2,param3]};
      }
      
      public function getTownMapPos(param1:int) : Array
      {
         if(!_townMapPos[param1])
         {
            return [0,0];
         }
         return _townMapPos[param1].pos;
      }
   }
}

