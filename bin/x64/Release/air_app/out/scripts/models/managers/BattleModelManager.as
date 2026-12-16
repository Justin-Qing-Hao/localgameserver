package models.managers
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.BattleModelManagerBase;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.EID;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.RevivePlayerCmd;
   import controllers.battle.StageClearCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.AssetName;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.vo.BattleLevelParam;
   import models.vo.DropVO;
   import models.vo.ExpConfigVO;
   import models.vo.LevelDropVo;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import prefabs.DropDown;
   import prefabs.scripts.ManEntity;
   import viewers.component.HurtEffect;
   import xingdou.MazeDungeonManager;
   
   public class BattleModelManager extends BattleModelManagerBase
   {
      
      public static var test10000:Boolean;
      
      public static var testDamageRandom1:Boolean;
      
      public static var openNape:Boolean = true;
      
      public static var openjuggler:Boolean = true;
      
      public static var openBattlemap:Boolean = true;
      
      public static var testFrame:Number = 12;
      
      public static var _testReplay:Boolean;
      
      public static var closePetAI:Boolean;
      
      public static var closePetElfEffect:Boolean;
      
      public static var showBaoJi:Boolean = true;
      
      private var _hpToXPArr:Array;
      
      private var _randomSeed:Number;
      
      private var _dropLevelVo:LevelDropVo;
      
      private var _dropObjects:Object = {};
      
      private var _pickObject:Object;
      
      private var _finishCopy:Object;
      
      private var _deletedItems:Object;
      
      private var _hurtMan:Object = {};
      
      private var _petPkLog:Object = {};
      
      private var hurtEffects:Array = [];
      
      private var _levelMonsters:Object;
      
      public function BattleModelManager()
      {
         super();
      }
      
      public static function getIns() : BattleModelManager
      {
         return Singleton.getIns(BattleModelManager);
      }
      
      public static function calHitRate(param1:UserVO, param2:UserVO, param3:SkillParam) : Number
      {
         var _loc5_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param1.level);
         var _loc8_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param2.level);
         var _loc13_:Number = _loc8_.hitAttribute;
         var _loc4_:Number = _loc5_.dodgeAttribute;
         var _loc7_:Number = param2.getBuffProperty("fixedDodgeRate");
         var _loc9_:Number = 0;
         if(param3)
         {
            _loc9_ = param3.getCheatValue("hit") * param1.hit;
         }
         var _loc10_:Number = param1.allhit + _loc9_;
         var _loc15_:Number = param2.alldodge;
         var _loc14_:Number = _loc10_ / _loc13_ - _loc15_ / _loc4_;
         var _loc11_:Number = _loc14_ / (Math.abs(_loc14_) + 1);
         var _loc12_:Number = 1 + _loc11_ - _loc7_;
         if(_loc12_ < 0)
         {
            _loc12_ = 0;
         }
         else if(_loc12_ > 1)
         {
            _loc12_ = 1;
         }
         var _loc6_:Number = param1.getBuffProperty("hitPercent");
         _loc12_ += _loc6_;
         if(_loc12_ < 0)
         {
            _loc12_ = 0;
         }
         else if(_loc12_ > 1)
         {
            _loc12_ = 1;
         }
         return _loc12_;
      }
      
      public static function calBaoJiRate(param1:UserVO, param2:UserVO, param3:SkillParam) : Number
      {
         var _loc4_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param2.level);
         var _loc9_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param1.level);
         var _loc11_:Number = _loc4_.criticalMax;
         var _loc7_:Number = 0;
         if(param3)
         {
            _loc7_ = (param1.critical + _loc9_.criticalMax * 2) * param3.getCheatValue("critical");
         }
         var _loc5_:Number = (param1.allcritical + _loc7_) / _loc11_;
         var _loc8_:Number = _loc9_.toughnessMax;
         var _loc10_:Number = param2.alltoughness / _loc8_;
         var _loc6_:Number = _loc5_ - _loc10_ + param1.getbaoJiRate() + param2.getHurtBaoJIRate();
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         else if(_loc6_ > 1)
         {
            _loc6_ = 1;
         }
         return _loc6_;
      }
      
      public function get levelMonsters() : Object
      {
         return this._levelMonsters;
      }
      
      override public function init() : void
      {
         super.init();
         clearPick();
         _hpToXPArr = [];
         _hurtMan = {};
         EID.reset();
         QCOnServerFrame.FRAMES.length = 0;
         QCOnServerFrame.cliCurrFrame = 0;
         QCOnServerFrame.lastCurrFrame = 0;
         StageClearCmd.Sended = false;
         RevivePlayerCmd.Sended = false;
         SimpleTextLog.getIns().clear();
         isEscape = false;
         DropDown.ZIndex = 0;
         CacheManager.getIns().clear();
         NumberManager.getIns().clear();
         SkillEntity.Clear();
         hurtEffects.length = 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         updateUser(param1);
         updatemonsterUser(param1);
      }
      
      override public function checkHurtManData() : void
      {
         var _loc7_:int = 0;
         var _loc6_:AttackInfoVO = null;
         var _loc2_:SkillParam = null;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Number = NaN;
         super.checkHurtManData();
         var _loc4_:Array = _attackInfos;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc2_ = _loc6_.skill;
            if(_loc2_.skillConfig.addXPMax > 0)
            {
               _loc1_ = _loc2_.skillConfig.addXPMax;
            }
            else
            {
               _loc1_ = _loc2_.skillConfig.addXP * _loc2_.atkMax;
            }
            if(_loc2_ && _loc2_.skillConfig.addXPTotal < _loc1_)
            {
               _loc5_ = _loc2_.skillConfig.addXP;
               if(_loc5_ + _loc2_.skillConfig.addXPTotal > _loc1_)
               {
                  _loc5_ = _loc1_ - _loc2_.skillConfig.addXPTotal;
               }
               _loc6_.attUser.updateXP(_loc5_);
               if(_loc6_.attUser.addXpUservo)
               {
                  _loc3_ = Number(_loc6_.attUser.getBuffProperty("xpRatio") || 0);
                  _loc6_.attUser.addXpUservo.updateXP(_loc5_ * _loc6_.attUser.addXpUservoRatio * (1 + _loc3_));
               }
               _loc6_.hurtUser.updateXP(GameFrame.battleModelManager.calXP(_loc6_.attUser,_loc6_.hurtUser,_loc2_.skillConfig));
               _loc2_.skillConfig.addXPTotal += _loc5_;
            }
            _loc7_++;
         }
         _attackInfos.length = 0;
      }
      
      private function updateUser(param1:Number) : void
      {
         var _loc3_:UserVO = null;
         var _loc5_:int = 0;
         var _loc4_:PetUserVO = null;
         var _loc2_:PetUserVO = null;
         var _loc6_:Boolean = false;
         _loc5_ = 0;
         while(_loc5_ < _levelInfo.users.length)
         {
            _loc3_ = _levelInfo.users[_loc5_] as UserVO;
            if(_loc3_)
            {
               _loc3_.advanceTime(param1);
               ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc3_);
               if(!(_levelInfo.isMultiplayer && _levelInfo.isShowStageClear == false))
               {
                  _loc4_ = PetModelManamger.getIns().getMyFight(_loc3_.ps);
                  if(_levelInfo.Config.isTongTian())
                  {
                     _loc4_ = _loc3_.currentPet as PetUserVO;
                  }
                  if(_loc4_)
                  {
                     _loc4_.advanceTime(param1);
                     ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc4_);
                     _loc2_ = _loc4_.horseUserVo;
                     if(_loc2_)
                     {
                        _loc2_.advanceTime(param1);
                        ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc2_);
                     }
                  }
               }
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _levelInfo.transing_users.length)
         {
            _loc3_ = _levelInfo.transing_users[_loc5_] as UserVO;
            _loc3_.advanceTime(param1);
            ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc3_);
            _loc5_++;
         }
      }
      
      private function updatemonsterUser(param1:Number) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < _levelInfo.musers.length)
         {
            _loc2_ = _levelInfo.musers[_loc3_] as UserVO;
            _loc2_.advanceTime(param1);
            _loc3_++;
         }
      }
      
      public function clearPick() : void
      {
         _finishCopy = {};
         _pickObject = {
            "pickItems":[],
            "mobIds":[]
         };
         _deletedItems = {
            "sellItems":{},
            "useItems":{},
            "equipID":[]
         };
         _pickObject.deletedItems = _deletedItems;
         _pickObject.p1OnEquips = null;
         _pickObject.p2OnEquips = null;
         _dropObjects = {};
      }
      
      public function buildMonsters(param1:Object) : void
      {
         _levelMonsters;
         if(!_levelMonsters)
         {
            _levelMonsters = {};
         }
         for(var _loc2_:String in param1)
         {
            _levelMonsters[Number(_loc2_)] = param1[_loc2_];
         }
      }
      
      public function getLevelMonster(param1:int, param2:Object) : Number
      {
         var _loc3_:Array = null;
         for(var _loc4_:String in param2)
         {
            _loc3_ = param2[_loc4_];
            if(_loc3_[0] == param1)
            {
               return Number(_loc4_);
            }
         }
         return 0;
      }
      
      public function buildDrops(param1:Object) : void
      {
         if(_dropLevelVo)
         {
            _dropLevelVo.Destroy();
            _dropLevelVo = null;
         }
         if(param1)
         {
            _dropLevelVo = DropModelManager.getIns().buildDropByServerData(param1);
         }
      }
      
      public function HasManByDrop(param1:Number) : int
      {
         if(!this._dropLevelVo)
         {
            return 0;
         }
         return this._dropLevelVo.hasDropByMonsterId(param1);
      }
      
      public function getDrop(param1:int, param2:int = -1) : Vector.<DropVO>
      {
         var _loc3_:Vector.<DropVO> = new Vector.<DropVO>();
         if(!_dropLevelVo)
         {
            return _loc3_;
         }
         return _dropLevelVo.getDropByMonsterId(param1,currentMonsterDead[param1] - 1);
      }
      
      override public function getMeAllRoleDead() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < levelInfo.users.length)
         {
            if(levelInfo.users[_loc1_] && levelInfo.users[_loc1_].isDie == false && levelInfo.users[_loc1_].isNotJoinBattle == false && levelInfo.users[_loc1_].isMe)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      override public function getAllMonsterDead() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < levelInfo.Config.screenStart.length)
         {
            _loc1_ = ManCreateManager.getIns().getScreenAllMonsterDead(_loc2_ + 1);
            if(!_loc1_)
            {
               return _loc1_;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function getAllNpcDead() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < levelInfo.Config.screenStart.length)
         {
            _loc1_ = ManCreateManager.getIns().getScreenAllNpcDead(_loc2_ + 1);
            if(!_loc1_)
            {
               return _loc1_;
            }
            _loc2_++;
         }
         return true;
      }
      
      override public function getMonsterBirthAllDead(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         return ManCreateManager.getIns().getMonsterBirthAllDead(param1);
      }
      
      override public function getBossDead() : Boolean
      {
         var _loc1_:Boolean = false;
         return ManCreateManager.getIns().getBossDead();
      }
      
      public function getFinishCopyToServer(param1:Boolean) : Object
      {
         if(!_dropLevelVo)
         {
            return null;
         }
         _finishCopy.index = 0;
         return _finishCopy;
      }
      
      override public function calXP(param1:UserVOBase, param2:UserVOBase, param3:SkillConfigVO) : int
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = param2.hp / param2.hpMax * 100;
         if(_loc4_ < 100 && _loc4_ >= 0)
         {
            if(!_hpToXPArr[param2.Id])
            {
               _hpToXPArr[param2.Id] = [];
               _hpToXPArr[param2.Id] = new Array(100);
               _loc7_ = 0;
               while(_loc7_ < _hpToXPArr[param2.Id].length)
               {
                  _hpToXPArr[param2.Id][_loc7_] = 0;
                  _loc7_++;
               }
            }
            _loc6_ = _loc4_;
            while(_loc6_ < 100)
            {
               if(_hpToXPArr[param2.Id][_loc6_] == 0)
               {
                  _hpToXPArr[param2.Id][_loc6_] = 1;
                  _loc5_ += CommonConfig.hpToXP;
               }
               _loc6_++;
            }
         }
         param2.updateXP(_loc5_);
         return _loc5_;
      }
      
      override public function calDamage(param1:UserVOBase, param2:UserVOBase, param3:SkillParam, param4:Boolean, param5:Boolean = false) : DamageInfoParam
      {
         var _loc24_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc26_:SkillConfigVO = null;
         var _loc17_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc6_:Boolean = false;
         var _loc13_:String = null;
         var _loc22_:SkillConfigVO = param3.skillConfig;
         var _loc14_:DamageInfoParam = new DamageInfoParam();
         _loc14_.value2 = 0;
         var _loc11_:Number = this.getRandom("calDamage");
         var _loc25_:Number = calHitRate(param1 as UserVO,param2 as UserVO,param3);
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2(QCOnServerFrame.cliCurrFrame,"calDamage",_loc22_.id,_loc22_.name,"等级=" + _loc22_.getRealLevel(),"rnd=" + _loc11_,"hitRate=" + _loc25_,"skillDefaultRatio=" + _loc22_.skillDefaultRatio);
         }
         if(param1.type == "item")
         {
            _loc25_ = 1;
         }
         if(_loc25_ < 1)
         {
            if(param5)
            {
               _loc25_ = 1;
            }
            if(_loc11_ > _loc25_)
            {
               _loc25_ = 0;
            }
         }
         if(_loc25_ == 0)
         {
            _loc14_.type = 2;
            _loc14_.value = _loc14_.value2 = 0;
            return _loc14_;
         }
         var _loc9_:Number = 0;
         var _loc12_:Number = calBaoJiRate(param1 as UserVO,param2 as UserVO,param3);
         _loc12_ = _loc12_ + param1.getBuffProperty("criticalRatio");
         if(_loc22_.id == 1001050)
         {
            if(param1.takeSkills[ActionState.SkillPassive] && param1.takeSkills[ActionState.SkillPassive].skid == 1301010)
            {
               _loc12_ = 1;
            }
         }
         if(param1.takeSkills[ActionState.SkillPassive] && param1.takeSkills[ActionState.SkillPassive].skid == 1301110)
         {
            _loc7_ = param1.totalLoastHpPercent;
            _loc26_ = SkillModelManager.getIns().getSkillConfigVOByID(1301110);
            _loc17_ = Number(_loc26_.custom.a || 111);
            _loc15_ = Number(_loc26_.custom.b || 111);
            _loc16_ = Number(_loc26_.custom.c || 111);
            _loc21_ = Number(_loc26_.custom.k || 111);
            _loc28_ = Number(_loc26_.custom.y || 111);
            _loc27_ = Number(_loc26_.custom.z || 111);
            _loc18_ = Number(_loc26_.custom.n || 111);
            _loc8_ = Number(_loc26_.custom.MAX || 0.35);
            if(_loc12_ < 1)
            {
               _loc29_ = _loc21_ * _loc7_ / (_loc28_ + _loc7_) + _loc27_;
               if(_loc29_ > _loc8_)
               {
                  _loc29_ = _loc8_;
               }
               else if(_loc29_ < _loc27_)
               {
                  _loc29_ = _loc27_;
               }
               _loc12_ += _loc29_;
            }
            _loc24_ = Math.min(_loc7_ / _loc16_ * _loc18_,_loc18_) * (param1.hp / param1.allhpMax) / (param1.hp / param1.allhpMax + _loc17_) + _loc15_;
            SimpleTextLog.getIns().log2("lostHpPercent=",_loc7_,"addBaojiRatio=",_loc29_,"damageAddPercent=",_loc24_);
         }
         if(this._levelInfo && this._levelInfo.isXingDou && param1.type == "role")
         {
            _loc12_ += MazeDungeonManager.getIns().GetAddBaoJiRatio(param1 as UserVO);
         }
         if(BattleModelManager.test10000)
         {
            _loc12_ = 0.5;
         }
         if(BattleModelManager.showBaoJi == false)
         {
            _loc12_ = 0;
         }
         var _loc10_:Number = this.getRandom("baojiRatio",false);
         if(_loc10_ < _loc12_)
         {
            _loc9_ = calBaoJiDamage(param1 as UserVO,param2 as UserVO,param3);
            _loc14_.type = 1;
         }
         else
         {
            _loc9_ = calPhysicalDamage(param1 as UserVO,param2 as UserVO,param3,0);
            _loc14_.type = 0;
         }
         var _loc19_:int = param1.hitCombo;
         if(param1.takeSkills[ActionState.SkillPassive] && param1.takeSkills[ActionState.SkillPassive].skid == 1303110)
         {
            _loc23_ = (Math.pow(_loc19_ * 25,0.5) - (25 - _loc19_) / 10) / 100;
            if(_loc19_ >= 25)
            {
               _loc23_ = 0.25;
            }
            if(_loc23_ > 0.25)
            {
               _loc23_ = 0.25;
            }
            if(_loc23_ < 0)
            {
               _loc23_ = 0;
            }
            _loc9_ *= 1 + _loc23_;
         }
         if(param1.takeSkills[ActionState.SkillPassive] && param1.takeSkills[ActionState.SkillPassive].skid == 1303210)
         {
            _loc6_ = true;
            if(param2.boss == 1)
            {
               if(param2.hp / param2.allhpMax > 0.2)
               {
                  _loc6_ = false;
               }
            }
            else if(param2.type == "role")
            {
               if(param2.hp / param2.allhpMax > 0.2)
               {
                  _loc6_ = false;
               }
            }
            else if(param2.hp / param2.allhpMax > 0.5)
            {
               _loc6_ = false;
            }
            if(param4 == false)
            {
               _loc6_ = false;
            }
            if(_loc6_)
            {
               _loc11_ = this.getRandom("ansha",false);
               if(_loc11_ < _loc9_ / param2.hp * 0.35)
               {
                  _loc14_.value2 = param2.hp;
               }
            }
         }
         var _loc20_:Number = 0;
         if(_loc22_.type > 0)
         {
            _loc13_ = ResistType.Types[_loc22_.type];
            _loc13_ = "all" + _loc13_;
            _loc20_ = Number(param2[_loc13_]);
            if(isNaN(_loc20_))
            {
               _loc20_ = param2[_loc13_] = 0;
            }
            if(_loc20_ > 0)
            {
               _loc20_ /= _loc20_ + 100;
            }
            else if(_loc20_ < 0)
            {
               _loc20_ /= 100;
            }
            else
            {
               _loc20_ = 0;
            }
         }
         _loc9_ *= 1 - _loc20_;
         _loc9_ = int(_loc9_);
         if(_loc22_.skillDefaultRatio != 0)
         {
            _loc9_ *= 1 + _loc22_.skillDefaultRatio;
         }
         if(isNaN(_loc24_) == false)
         {
            _loc9_ *= 1 + _loc24_;
         }
         if(_loc9_ < 1)
         {
            _loc9_ = 1;
         }
         _loc14_.value = _loc9_;
         if(_loc9_ == 1)
         {
            _loc9_;
         }
         SimpleTextLog.getIns().log2("S=",_loc9_,"at.Id=" + param1.Id,"hu.Id=" + param2.Id,"skp.id=" + param3.id,param3.skillConfig.name,"at=" + param1.name + "hu.charId=" + param2.charId + "campid=" + (param1.campId + "—" + param2.campId));
         return _loc14_;
      }
      
      override public function calBaoJiDamageAdd(param1:UserVO, param2:UserVO, param3:SkillParam) : Number
      {
         var _loc9_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param1.level);
         var _loc5_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param2.level);
         var _loc7_:Number = _loc5_.luckyMax;
         var _loc12_:Number = 0;
         if(param3)
         {
            _loc12_ = (param1.lucky + _loc9_.luckyMax * 2) * param3.getCheatValue("lucky");
         }
         var _loc10_:Number = param1.alllucky + _loc12_;
         _loc10_ += _loc10_ * param1.getBuffProperty("luckyRatio");
         var _loc6_:Number = _loc10_ / _loc7_;
         var _loc11_:Number = _loc9_.guardianMax;
         var _loc4_:Number = param2.allguardian / _loc11_;
         var _loc8_:Number = 1 + _loc6_ - _loc4_;
         if(_loc8_ < 0)
         {
            _loc8_ = 0;
         }
         else if(_loc8_ > 2)
         {
            _loc8_ = 2;
         }
         return _loc8_;
      }
      
      public function calBaoJiDamage(param1:UserVO, param2:UserVO, param3:SkillParam) : int
      {
         var _loc6_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param1.level);
         var _loc9_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param2.level);
         var _loc5_:Number = _loc9_.luckyMax;
         var _loc7_:Number = 0;
         if(param3)
         {
            _loc7_ = (param1.lucky + _loc6_.luckyMax * 2) * param3.getCheatValue("lucky");
         }
         var _loc12_:Number = param1.alllucky + _loc7_;
         _loc12_ += _loc12_ * param1.getBuffProperty("luckyRatio");
         var _loc10_:Number = _loc12_ / _loc5_;
         var _loc13_:Number = _loc6_.guardianMax;
         var _loc8_:Number = param2.allguardian / _loc13_;
         var _loc11_:Number = 1 + _loc10_ - _loc8_;
         if(_loc11_ < 0)
         {
            _loc11_ = 0;
         }
         else if(_loc11_ > 2)
         {
            _loc11_ = 2;
         }
         var _loc4_:int = calPhysicalDamage(param1,param2,param3,_loc11_);
         return int(_loc4_ * (1 + _loc11_));
      }
      
      private function calPhysicalDamage(param1:UserVO, param2:UserVO, param3:SkillParam, param4:Number) : int
      {
         var _loc7_:int = 0;
         var _loc10_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc17_:Object = null;
         var _loc6_:Object = null;
         var _loc5_:Object = null;
         var _loc19_:Number = NaN;
         var _loc15_:SkillConfigVO = param3.skillConfig;
         var _loc18_:Number = _loc15_.getRealLevel() - 1;
         if(_loc15_.skillAddLevelMax > 0)
         {
            _loc18_ = Math.min(_loc15_.skillAddLevelMax,_loc18_);
         }
         var _loc11_:Number = _loc15_.GetSkillDefault() + _loc15_.skillAdd * _loc18_ + _loc15_.skillAdd * param1.getBuffProperty("skillAdd");
         if(_loc15_.skillType == 3)
         {
            _loc7_ = param1.level - 1;
            if(_loc7_ > _loc15_.skillAddLevelMax)
            {
               _loc7_ = Math.min(_loc15_.skillAddLevelMax,_loc7_);
            }
            if(param1.isQc || param1.isPvP)
            {
               _loc7_ = 0;
            }
            _loc11_ = _loc15_.GetSkillDefault() + _loc15_.skillAdd * _loc7_;
         }
         if(_loc11_ == 0)
         {
            _loc11_ = 1;
         }
         if(_loc15_.level < 1)
         {
            if(GameData.isDebug)
            {
               trace("技能等级=0" + _loc15_.name);
            }
            _loc15_.level = 1;
         }
         var _loc8_:Number = 0;
         if(_loc15_.skillCountAdd.length < _loc15_.getRealLevel())
         {
            if(_loc15_.skillCountAdd.length > 0)
            {
               _loc8_ = Number(_loc15_.skillCountAdd[_loc15_.skillCountAdd.length - 1]);
            }
            if(isNaN(_loc8_))
            {
               _loc8_ = 0;
            }
         }
         else
         {
            _loc8_ = Number(_loc15_.skillCountAdd[_loc15_.getRealLevel() - 1]);
         }
         var _loc12_:Number = 0;
         if(param3)
         {
            _loc12_ = param3.getCheatValue("atk") * param1.atk;
         }
         var _loc13_:Number = param1.allatk + _loc12_;
         var _loc20_:Number = 0.95 + 0.10000000000000009 * getRandom("calPhysicalDamage");
         if(testDamageRandom1)
         {
            _loc20_ = 1;
         }
         var _loc16_:Number = Math.max(_loc13_ - param2.allphyDef,1) * _loc20_ * _loc11_ + _loc8_;
         if(_loc15_.id == 1105101 || _loc15_.id == 3105408)
         {
            _loc10_ = 0;
            if(param3)
            {
               _loc10_ = param3.getCheatValue("phyDef") * param1.phyDef;
            }
            _loc14_ = param1.allphyDef + _loc10_;
            _loc9_ = 0.425;
            _loc17_ = _loc15_.custom;
            if(_loc17_ && _loc17_.hasOwnProperty("damageRatio"))
            {
               _loc9_ = Number(_loc17_.damageRatio);
            }
            _loc16_ += _loc14_ * _loc9_;
         }
         else if(_loc15_.id == 1105060 || _loc15_.id == 1105061 || _loc15_.id == 1105062)
         {
            if(param1.secretSkill && param1.secretSkill["1105060"])
            {
               _loc6_ = param1.secretSkill["1105060"];
               _loc5_ = _loc6_["15061001"];
               if(_loc5_ && _loc5_.equip == 1)
               {
                  _loc19_ = param1.allphyDef;
                  _loc16_ += _loc19_ * 0.8;
               }
            }
         }
         return _loc16_;
      }
      
      override public function getHurtEffectAll(param1:Point) : *
      {
         if(this.hurtEffects.length < 1)
         {
            this.hurtEffects.push(ModelManager.getHurtEffectAll(param1));
         }
         var _loc2_:HurtEffect = this.hurtEffects.shift();
         _loc2_.Play();
         _loc2_.x = param1.x;
         _loc2_.y = param1.y;
         return _loc2_;
      }
      
      override public function pushHurtEffectAll(param1:HurtEffect) : void
      {
         this.hurtEffects.push(param1);
      }
      
      override public function getLevelUpgrade() : *
      {
         return ModelManager.getLevelUpgrade();
      }
      
      override public function calProtectPoint(param1:UserVOBase, param2:SkillConfigVO, param3:Number = 1, param4:Boolean = false) : int
      {
         var _loc5_:int = param2.id;
         if(_loc5_ == 1103122)
         {
            _loc5_ = 1103121;
         }
         else if(_loc5_ == 1103122)
         {
            _loc5_ = 1103121;
         }
         else if(_loc5_ == 1103123)
         {
            _loc5_ = 1103121;
         }
         else if(_loc5_ == 1103124)
         {
            _loc5_ = 1103121;
         }
         else if(_loc5_ == 1103125)
         {
            _loc5_ = 1103121;
         }
         else if(_loc5_ == 1101622)
         {
            _loc5_ = 1101620;
         }
         else if(param2.addXpBySkillId > 0)
         {
            _loc5_ = param2.addXpBySkillId;
         }
         var _loc8_:int = 0;
         if(_hurtMan.hasOwnProperty(param1.Id) == false)
         {
            _hurtMan[param1.Id] = {};
         }
         if(_hurtMan[param1.Id].hasOwnProperty(_loc5_) == false)
         {
            _hurtMan[param1.Id][_loc5_] = 0;
         }
         if(!param4)
         {
            _hurtMan[param1.Id][_loc5_]++;
         }
         var _loc10_:int = int(_hurtMan[param1.Id][_loc5_]);
         if(param2.isProtectPointAdd == 0)
         {
            _loc10_ = 1;
         }
         if(param4)
         {
            _loc10_ = 1;
         }
         var _loc9_:int = param2.protectPoint;
         var _loc6_:int = param2.protectPointB;
         var _loc7_:Boolean = false;
         if(this.levelInfo && (this.levelInfo.Config.isPvP() || this.levelInfo.Config.isPk() || this.levelInfo.Config.isQc() || this.levelInfo.Config.isXzQc() || this.levelInfo.Config.isQc2() || this.levelInfo.Config.isPvP2() || this.levelInfo.Config.isTongTian() || this.levelInfo.Config.countdownMode > 0))
         {
            _loc9_ = int(param2.pvpProtectPoint || 0);
            _loc6_ = int(param2.pvpProtectPointB || 0);
            _loc7_ = true;
         }
         var _loc11_:int = _loc9_ * param3 * _loc10_;
         _loc11_ = _loc9_ + (_loc6_ || 0) * (_loc10_ - 1);
         if(_loc7_)
         {
            _loc11_ = Math.min(_loc11_,param2.pvpProtectPointMax || 999999999);
         }
         else
         {
            _loc11_ = Math.min(_loc11_,param2.protectPointMax || 999999999);
         }
         _loc11_ *= param3;
         if(param4)
         {
         }
         if(_loc11_ == 0)
         {
            _hurtMan[param1.Id][_loc5_]--;
            if(_hurtMan[param1.Id][_loc5_] < 0)
            {
               _hurtMan[param1.Id][_loc5_] = 0;
            }
         }
         param1.nowProScore += _loc11_;
         return param1.nowProScore;
      }
      
      override public function clearProtectPointSKill(param1:UserVOBase) : void
      {
         if(_hurtMan.hasOwnProperty(param1.Id))
         {
            delete _hurtMan[param1.Id];
         }
      }
      
      override public function resetProtectPoint(param1:UserVOBase) : void
      {
         delete _hurtMan[param1.Id];
      }
      
      override public function removeMonsterResource() : void
      {
         super.removeMonsterResource();
         if(!levelInfo)
         {
            return;
         }
         var _loc9_:Dictionary = ManResourceManager.getIns().getAllResource();
         var _loc8_:Dictionary = new Dictionary();
         for(var _loc6_:String in _loc9_)
         {
            _loc8_[_loc6_] = _loc9_[_loc6_];
         }
         var _loc4_:Array = [];
         var _loc2_:Array = [];
         var _loc1_:Array = [2506,2508,2505,2501,2504,2502];
         _loc2_.push(ResourceManager.getIns().getAssetURLByName("mission2"));
         for each(var _loc5_:ManResourceVO in _loc8_)
         {
            if(_loc2_.indexOf(_loc5_.Url) < 0)
            {
               ManResourceManager.getIns().Dispose(_loc5_);
            }
         }
         for each(var _loc3_:ManResourceVO in _loc8_)
         {
            _loc3_.checkRes();
         }
         for(var _loc7_:String in _loc8_)
         {
            delete _loc8_[_loc7_];
         }
         _loc8_ = null;
      }
      
      public function removePetBrawlResource() : void
      {
         if(!levelInfo)
         {
            return;
         }
         var _loc8_:Dictionary = ManResourceManager.getIns().getAllResource();
         var _loc7_:Dictionary = new Dictionary();
         for(var _loc5_:String in _loc8_)
         {
            _loc7_[_loc5_] = _loc8_[_loc5_];
         }
         var _loc3_:Array = [];
         var _loc1_:Array = [];
         for each(var _loc4_:ManResourceVO in _loc7_)
         {
            if(_loc4_.Url.indexOf(AssetName.PET_BRAWL) == -1)
            {
               ManResourceManager.getIns().Dispose(_loc4_);
            }
         }
         for each(var _loc2_:ManResourceVO in _loc7_)
         {
            _loc2_.checkRes();
         }
         for(var _loc6_:String in _loc7_)
         {
            delete _loc7_[_loc6_];
         }
         _loc7_ = null;
         DragonBoneManager.getIns().clear([ResourceManager.getIns().getAssetURLByName(AssetName.PET_BRAWL)]);
      }
      
      private function getNpcMansUrls(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = int(param1[_loc6_]);
            _loc3_ = ManModelManager.getIns().getNPCById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManNormalURL());
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function getMansURls(param1:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc6_ = int(param1[_loc7_]);
            _loc3_ = ManModelManager.getIns().getManById(_loc6_);
            _loc4_ = _loc3_.resourceId;
            _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
            _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
            if(_loc5_.battle)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
            }
            if(_loc5_.battle2 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
            }
            _loc7_++;
         }
         return _loc2_;
      }
      
      public function getRoleAllSkillAssUrl(param1:int) : Array
      {
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         var _loc5_:RoleConfigVO = ManModelManager.getIns().getManById(param1,false);
         for each(var _loc3_:SkillConfigVO in _loc5_.skills)
         {
            if(_loc3_ && _loc3_.resourceId > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
               if(_loc4_.battle != null)
               {
                  _loc2_.push(_loc4_.getManBattleURL());
               }
               if(_loc4_.battle2 != null)
               {
                  _loc2_ = _loc2_.concat(_loc4_.getManBattle2URLs());
               }
            }
         }
         return _loc2_;
      }
      
      override public function getPropResourceIdById(param1:int) : int
      {
         var _loc2_:int = 0;
         return int(ItemVoManager.getIns().getResourceIdById(param1));
      }
      
      override public function getHatredEntity(param1:GameObject) : GameObject
      {
         var _loc2_:* = null;
         var _loc3_:GameObject = null;
         if(levelInfo && (levelInfo.isUnionBoss || levelInfo.isWorldBoss))
         {
            try
            {
               _loc3_ = getEntityByUserVo(levelInfo.users[0]);
               if(_loc3_ && param1 && param1.campId == 2)
               {
                  return _loc3_;
               }
            }
            catch(error:Error)
            {
            }
         }
         return super.getHatredEntity(param1);
      }
      
      override public function removeMapResource() : void
      {
         var _loc3_:AssetItem = null;
         super.removeMapResource();
         if(!levelInfo)
         {
            return;
         }
         var _loc6_:Dictionary = new Dictionary();
         var _loc4_:Array = [];
         var _loc2_:Array = [];
         var _loc5_:String = AssetsURL.getMapURL((levelInfo.Config.swfURL || levelInfo.Config.mapURL) + ".swf");
         _loc2_.push(_loc5_);
         _loc3_ = AssetManager.getIns().getAsset(_loc5_);
         if(_loc3_)
         {
            _loc3_.destory();
         }
         var _loc1_:String = ".tmx";
         _loc5_ = AssetsURL.getMapURL(levelInfo.Config.mapURL + _loc1_);
         _loc3_ = AssetManager.getIns().getAsset(_loc5_);
         if(_loc3_)
         {
            _loc3_.destory();
         }
      }
      
      override public function SetP2Position(param1:GameObject) : void
      {
         var _loc8_:Vector2D = null;
         var _loc5_:Vector.<UserVOBase> = undefined;
         var _loc2_:Boolean = false;
         var _loc7_:int = 0;
         var _loc4_:UserVOBase = null;
         var _loc6_:GameObject = null;
         _loc7_ = 0;
         _loc4_ = null;
         _loc6_ = null;
         var _loc3_:Vector2D = null;
         super.SetP2Position(param1);
         if(levelInfo)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc8_ = param1.Position.clone();
               _loc5_ = levelInfo.users;
               _loc2_ = false;
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc4_ = _loc5_[_loc7_];
                  if(_loc4_)
                  {
                     _loc6_ = GameFrame.battleModelManager.getEntityByUservoId(_loc4_.Id);
                     if(_loc6_ == param1)
                     {
                        _loc2_ = true;
                        break;
                     }
                  }
                  _loc7_++;
               }
               if(_loc2_)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.length)
                  {
                     _loc4_ = _loc5_[_loc7_];
                     if(_loc4_)
                     {
                        _loc6_ = GameFrame.battleModelManager.getEntityByUservoId(_loc4_.Id);
                        if(_loc6_)
                        {
                           if(_loc6_ != param1)
                           {
                              _loc3_ = _loc8_.clone().subtract(_loc6_.Position);
                              if(Math.abs(_loc3_.x) >= 940 || Math.abs(_loc3_.y) >= 590 - 100)
                              {
                                 _loc6_.setPosition(_loc8_.clone());
                              }
                              break;
                           }
                        }
                     }
                     _loc7_++;
                  }
               }
            }
         }
      }
      
      public function addPetPkLog(param1:int, param2:Object, param3:Object) : void
      {
         var _loc4_:String = null;
         if(!param2)
         {
            this._petPkLog = {
               "uid":GameData.uid,
               "type":"petPk",
               "data":[]
            };
         }
         else
         {
            _loc4_ = "";
            if(param3.hitDamage)
            {
               _loc4_ = param3.hitDamage.concat();
            }
            if(!this._petPkLog.data[param1])
            {
               this._petPkLog.data[param1] = [];
            }
            this._petPkLog.data[param1].push({
               "key":param2,
               "v":{
                  "atk":param3.atk,
                  "reHP":param3.reHP,
                  "phyDef":param3.phyDef,
                  "hit":param3.hit,
                  "dodge":param3.dodge,
                  "toughness":param3.toughness,
                  "lucky":param3.lucky,
                  "guardian":param3.guardian,
                  "hp":param3.hp,
                  "hitDamage":_loc4_,
                  "addHP":param3.addHP,
                  "charId":param3.charId,
                  "time":GameFrame.time
               }
            });
         }
      }
      
      public function savePetPkLog() : void
      {
         SimpleTextLog.getIns().log2("savePetPkLog" + JSON.stringify(this._petPkLog));
         Unify.saveLogToSever(this._petPkLog);
      }
      
      override public function logPetPk(param1:UserVOBase, param2:Number) : void
      {
         if(!param1)
         {
            return;
         }
         if(this.levelInfo && BattleLevelParam(this.levelInfo).isPetPk)
         {
            if(!param1.hitDamage)
            {
               param1.hitDamage = [];
            }
            param1.hitDamage.push(param2);
         }
      }
      
      override public function logPetPkAddHP(param1:UserVOBase, param2:Number) : void
      {
         if(isNaN(param1.addHP))
         {
            param1.addHP = 0;
         }
         param1.addHP += param2;
      }
      
      override public function getLvNoLimitPosition() : Boolean
      {
         if(this.levelInfo && BattleLevelParam(levelInfo).Config.isTeacher())
         {
            return true;
         }
         if(this.isPersonalView())
         {
            return true;
         }
         return false;
      }
      
      override public function getIsHeTiInBattle(param1:*) : Boolean
      {
         var _loc4_:PetUserVO = null;
         var _loc3_:GameObject = null;
         var _loc2_:ManEntity = null;
         _loc3_ = GameFrame.battleModelManager.getPlayerByUserId(UserModelManager.getIns().getCurretPlayerInfo().uid,1);
         if(_loc3_ && _loc3_.tags.indexOf("horse") > -1)
         {
            if(_loc3_.tags.indexOf("heti") > -1)
            {
               _loc2_ = _loc3_.getComponent(ManEntity) as ManEntity;
               if(_loc2_ && _loc2_.userVo)
               {
                  _loc4_ = _loc2_.userVo as PetUserVO;
               }
            }
         }
         _loc3_ = GameFrame.battleModelManager.getPlayerByUserId(UserModelManager.getIns().getCurretPlayerInfo().uid,2);
         if(_loc3_ && _loc3_.tags.indexOf("horse") > -1)
         {
            if(_loc3_.tags.indexOf("heti") > -1)
            {
               _loc2_ = _loc3_.getComponent(ManEntity) as ManEntity;
               if(_loc2_ && _loc2_.userVo)
               {
                  _loc4_ = _loc2_.userVo as PetUserVO;
               }
            }
         }
         if(_loc4_ && _loc4_.entityId == param1)
         {
            return true;
         }
         return false;
      }
   }
}

