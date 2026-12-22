package models.vo
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.MCardManager;
   import flash.utils.Dictionary;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MonsterCardLevelVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class UserVO extends UserVOBase
   {
      
      protected var _fixedProperty:Object = {};
      
      public var isPKBoss:Boolean;
      
      private var _preName:String = "";
      
      public var isFixed:Boolean = false;
      
      public var inCampIndex:int;
      
      public var inStage:Boolean;
      
      public var devStrengthMax:int;
      
      public var devIntelligenceMax:int;
      
      public var devConstitutionMax:int;
      
      public var magicWeapon:*;
      
      private var _equipments:Equipment;
      
      private var _skillLevels:Object;
      
      public var isNewPlayer:Boolean;
      
      public var showFashion:int = 0;
      
      public var showWing:int = 0;
      
      public var showHalo:int = 0;
      
      public var showTitle:int = 0;
      
      public var showWeaponSpirit:int = 0;
      
      public var baoZhu:Object = {};
      
      public var mode:int;
      
      public var isCatchingPet:Boolean;
      
      public var currentPet:UserVO;
      
      public var buff_mian_yi:Boolean;
      
      public var isSecondPassword:Boolean = false;
      
      public var soar:Number = 0;
      
      public var sprint:Number = 0;
      
      public var flagDead:Boolean = false;
      
      public var children:UserVO;
      
      public var currentChildern:UserVO;
      
      public var professionType:int = 1;
      
      public var propSkills:Vector.<SkillConfigVO>;
      
      public var currPowerNum:int;
      
      public var sex:int;
      
      public var unionData:Object = {};
      
      public var townData:Object;
      
      public var playerId:Number = 0;
      
      public var wingSkill:Number = 0;
      
      public var pvpSeason:Object;
      
      public var panShiPower:int = 0;
      
      public var secretSkill:Object = {};
      
      public var loginIp:String = "无数据";
      
      private var _playerUserVo:UserVO;
      
      public var _totalLoastHpPercent:Number = 0;
      
      private var _prev:Object;
      
      public var pingTime:Number = 0;
      
      public var hurtPowerNum:int = 0;
      
      public var isUnionBossFriend:Boolean;
      
      public var isNotShowName:Boolean;
      
      public var isNotShowTitle:Boolean;
      
      private var _magicTriggers:Array;
      
      private var _wingSkillObj:Object;
      
      public var canNotUpdatePower:Boolean;
      
      public var entityAtkFunc:Function;
      
      public var ready:Boolean;
      
      public var checkTakeSkill:Boolean;
      
      public var transformingTakeSkill:TakeSkillParam;
      
      public var lockHP:Boolean;
      
      public function UserVO()
      {
         super();
      }
      
      public static function buildFormConfigVo(param1:RoleConfigVO) : UserVO
      {
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:SkillConfigVO = null;
         var _loc2_:UserVO = new UserVO();
         _loc2_.buildFromObject(param1.cloneToObject());
         _loc2_.charId = param1.id;
         _loc2_.configVo = param1;
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.mp = _loc2_.mpMax;
         for each(var _loc4_:SkillConfigVO in _loc2_.configVo.skills)
         {
            if(_loc4_.level == 0)
            {
               _loc4_.level = 1;
            }
         }
         _loc7_ = 0;
         while(_loc7_ < ActionState.ATTACK_NAMES.length)
         {
            _loc3_ = ActionState.ATTACK_NAMES[_loc7_];
            if(param1.hasOwnProperty(_loc3_))
            {
               _loc2_.setTakeSkill(param1[_loc3_],-1,_loc3_);
            }
            _loc7_++;
         }
         _loc2_.setTakeSkill(param1["skill1"],-1,"skill1");
         _loc2_.setTakeSkill(param1["skill2"],-1,"skill2");
         _loc2_.setTakeSkill(param1["skill3"],-1,"skill3");
         _loc2_.setTakeSkill(param1["skill4"],-1,"skill4");
         _loc2_.setTakeSkill(param1["skill5"],-1,"skill5");
         _loc2_.setTakeSkill(param1["aoyiSkill"],-1,"aoyiSkill");
         _loc2_.setTakeSkill(param1["appearSkill"],-1,"appear");
         _loc2_.setTakeSkill(param1["dieSkill"],-1,"dead");
         _loc2_.setTakeSkill(param1["protectSkill"],-1,"protect");
         if(param1.skills)
         {
            for(var _loc5_:String in param1.skills)
            {
               _loc6_ = param1.skills[_loc5_];
               _loc2_.setTakeSkill(_loc6_.id,-1,_loc5_);
            }
         }
         return _loc2_;
      }
      
      public static function getTest() : UserVO
      {
         var _loc1_:UserVO = new UserVO();
         _loc1_.charId = 2001;
         _loc1_.userId = _loc1_.charId;
         _loc1_.hurtSkills = new Dictionary();
         _loc1_.hpLoseDict = [];
         _loc1_.hatred = new Dictionary();
         _loc1_.atk = 522.8;
         _loc1_.hp = 250000;
         _loc1_.hpMax = _loc1_.hp;
         _loc1_.phyDef = 20.4;
         _loc1_.reMP = 1000;
         _loc1_.level = 1;
         _loc1_.magRes = 20.4;
         _loc1_.campId = 1;
         _loc1_.ps = 1;
         _loc1_.protectPoint = -1;
         _loc1_.mp = 1000;
         _loc1_.mpMax = _loc1_.mp;
         _loc1_.name = "测试人";
         _loc1_.keyBoard.setKey(87,"walkUp");
         _loc1_.keyBoard.setKey(65,"walkLeft");
         _loc1_.keyBoard.setKey(83,"walkDown");
         _loc1_.keyBoard.setKey(68,"walkRight");
         _loc1_.keyBoard.setKey(74,"attack");
         _loc1_.keyBoard.setKey(75,"jumpNormal");
         _loc1_.keyBoard.setKey(32,ActionState.WU_SHUAN);
         _loc1_.keyBoard.setKey(89,"skill1");
         _loc1_.keyBoard.setKey(85,"skill2");
         _loc1_.keyBoard.setKey(73,"skill3");
         _loc1_.keyBoard.setKey(79,"skill4");
         _loc1_.keyBoard.setKey(76,"skill5");
         return _loc1_;
      }
      
      public function get fixedProperty() : Object
      {
         return _fixedProperty;
      }
      
      public function get playerUserVo() : UserVO
      {
         return _playerUserVo;
      }
      
      public function set playerUserVo(param1:UserVO) : void
      {
         _playerUserVo = param1;
      }
      
      override public function get totalLoastHpPercent() : Number
      {
         return _totalLoastHpPercent;
      }
      
      public function set equipments(param1:Equipment) : void
      {
         _equipments = param1;
      }
      
      public function set preName(param1:String) : void
      {
         _preName = param1;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.hasOwnProperty("leagueId"))
         {
            unionData["id"] = param1.leagueId;
            unionData["name"] = param1.leagueName;
            unionData["job"] = int(param1.leagueJob);
         }
         this.reduceHPBuff = [];
         this.buffs = new Vector.<BuffVO>();
      }
      
      public function initEquipment(param1:Object) : void
      {
         _equipments = new Equipment();
         _equipments.updateItemHandler = updateItemHandler;
         _equipments.buildFromObject(param1.equipments);
         if(param1.hasOwnProperty("showFashion"))
         {
            this.showFashion = param1.showFashion;
         }
      }
      
      public function updateItemHandler(param1:ItemVo, param2:int) : void
      {
         var _loc9_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc12_:Object = null;
         var _loc10_:Number = NaN;
         var _loc8_:int = 0;
         var _loc13_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:ItemVo = null;
         var _loc11_:ItemVo = null;
         if(param1.type == "fashion")
         {
            if(!param1.fashionHasTime)
            {
               return;
            }
         }
         this.hpMax += param2 * param1.allhpMax;
         this.mpMax += param2 * param1.allmpMax;
         this.atk += param2 * param1.allatk;
         this.phyDef += param2 * param1.allphyDef;
         this.hit += param2 * param1.allhit;
         this.dodge += param2 * param1.alldodge;
         this.critical += param2 * param1.allcritical;
         this.toughness += param2 * param1.alltoughness;
         this.lucky += param2 * param1.alllucky;
         this.guardian += param2 * param1.allguardian;
         this.reHP += param2 * param1.allreHP;
         this.reMP += param2 * param1.allreMP;
         this.soar += param2 * param1.allsoar;
         this.sprint += param2 * param1.allsprint;
         this.lightResist += param2 * param1.alllightResist;
         this.darkResist += param2 * param1.alldarkResist;
         this.waterResist += param2 * param1.allwaterResist;
         this.fireResist += param2 * param1.allfireResist;
         this.woodResist += param2 * param1.allwoodResist;
         this.soilResist += param2 * param1.allsoilResist;
         this.windResist += param2 * param1.allwindResist;
         this.rayResist += param2 * param1.allrayResist;
         if(param1.inlayInfo && param1.inlayInfo.length > 0)
         {
            _loc9_ = 0;
            while(_loc9_ < param1.inlayInfo.length)
            {
               _loc4_ = param1.inlayInfo[_loc9_];
               updateItemHandler(_loc4_,param2);
               if(param1.injectLevel > 0)
               {
                  _loc12_ = AttributeValue.getPropVoConfigValues(_loc4_.id)[0];
                  _loc10_ = AttributeValue.getEquInjectNumber(param1,_loc12_.attributeName,_loc12_.num);
                  this[_loc12_.attributeName] += param2 * _loc10_;
               }
               if(param1.extract.hasOwnProperty("level"))
               {
                  _loc8_ = int(param1.extract.level);
                  if(_loc8_ > 0)
                  {
                     _loc12_ = AttributeValue.getPropVoConfigValues(_loc4_.id)[0];
                     _loc10_ = AttributeValue.getEquExtractNumber(param1,_loc12_.attributeName,_loc12_.num);
                     this[_loc12_.attributeName] += param2 * _loc10_;
                  }
               }
               _loc9_++;
            }
         }
         if(param1.recast)
         {
            _loc13_ = param1.recast;
            if(Unify.objLength(_loc13_) > 0)
            {
               _loc3_ = {};
               for(var _loc7_:String in _loc13_)
               {
                  _loc5_ = _loc13_[_loc7_];
                  _loc3_[_loc7_] = _loc5_.add;
               }
               _loc6_ = new ItemVo();
               _loc6_.buildFromObject(_loc3_);
               updateItemHandler(_loc6_,param2);
            }
         }
         if(param1.petElfAtt)
         {
            if(param1.petElfAtt.special)
            {
               _loc11_ = new ItemVo();
               _loc11_.buildFromObject(param1.petElfAtt.special);
               updateItemHandler(_loc11_,param2);
            }
         }
      }
      
      override public function Init() : void
      {
         super.Init();
         if(this.reEndurance > 0)
         {
            this.endurance = this.enduranceMax;
         }
         else if(this.reduceEndurance > 0)
         {
            this.endurance = this.enduranceMax;
         }
         else
         {
            this.endurance = 0;
         }
         removeBuffProperty();
         updateSkillcd(99);
         updateTakeSkillCd();
         this.hurtPowerNum = 0;
         this.reduceHPBuff = [];
         this._magicTriggers = [];
         if(this.secretSkill)
         {
            for each(var _loc2_:Object in this.secretSkill)
            {
               for each(var _loc1_:Object in _loc2_)
               {
                  delete _loc1_.time;
               }
            }
         }
         this.currPowerNum = 0;
         this._totalLoastHpPercent = 0;
      }
      
      public function setZero() : void
      {
         this.magRes = 0;
         this.reduceMagDef = 0;
         this.hit = 0;
         this.dodge = 0;
         this.critical = 0;
         this.toughness = 0;
         this.lucky = 0;
         this.guardian = 0;
         this.reHP = 0;
         this.reMP = 0;
         this.soar = 0;
         this.sprint = 0;
      }
      
      public function addBasicValue(param1:Object) : void
      {
         var _loc2_:* = param1.subType;
         var _loc3_:Number = this[_loc2_] + param1.count;
         this[_loc2_] = _loc3_;
      }
      
      override protected function onUpdateLevel() : void
      {
         this.hpMax += RoleConfigVO(this.configVo).hpMaxAdd;
         this.mpMax += RoleConfigVO(this.configVo).mpMaxAdd;
         this.atk += RoleConfigVO(this.configVo).atkAdd;
         this.phyDef += RoleConfigVO(this.configVo).phyDefAdd;
         this.hp = Math.round(this.hpMax);
         this.mp = Math.round(this.mpMax);
      }
      
      public function updateProperty() : void
      {
         this.hpMax += (level - 1) * RoleConfigVO(this.configVo).hpMaxAdd;
         this.mpMax += (level - 1) * RoleConfigVO(this.configVo).mpMaxAdd;
         this.atk += (level - 1) * RoleConfigVO(this.configVo).atkAdd;
         this.phyDef += (level - 1) * RoleConfigVO(this.configVo).phyDefAdd;
         this.hp = Math.round(this.hpMax);
         this.mp = Math.round(this.mpMax);
         this.lightResist += RoleConfigVO(this.configVo).lightResist;
         this.darkResist += RoleConfigVO(this.configVo).darkResist;
         this.waterResist += RoleConfigVO(this.configVo).waterResist;
         this.fireResist += RoleConfigVO(this.configVo).fireResist;
         this.woodResist += RoleConfigVO(this.configVo).woodResist;
         this.soilResist += RoleConfigVO(this.configVo).soilResist;
         this.windResist += RoleConfigVO(this.configVo).windResist;
         this.rayResist += RoleConfigVO(this.configVo).rayResist;
      }
      
      override public function getNextLevelExp() : Number
      {
         return UserModelManager.getIns().getNextLevelExp(this.level);
      }
      
      override public function updateExp(param1:int) : void
      {
         var _loc4_:int = 0;
         if(this.level >= CommonConfig.levelMax)
         {
            return;
         }
         this.exp = Math.min(int.MAX_VALUE,Number(this.exp) + param1);
         var _loc2_:Number = UserModelManager.getIns().getNextLevelExp(this.level);
         var _loc3_:int = this.level;
         while(_loc3_ < CommonConfig.levelMax && _loc2_ > 0 && this.exp >= _loc2_)
         {
            ++_loc3_;
            this.exp -= _loc2_;
            onAddLev(_loc3_,_loc2_);
            _loc2_ = UserModelManager.getIns().getNextLevelExp(_loc3_);
         }
         if(_loc3_ != this.level)
         {
            _loc4_ = _loc3_ - this.level;
            this.level = _loc3_;
            while(_loc4_ > 0)
            {
               onUpdateLevel();
               _loc4_--;
            }
            ApplicationFacade.getInstance().sendNotification("NF_ROLE_LEVEL_UPDATE",this);
            if(this.type == "role")
            {
               ApplicationFacade.getInstance().sendNotification("CMD_LEVEL_TASK_CHANGE");
            }
         }
      }
      
      protected function onAddLev(param1:int, param2:Number) : void
      {
      }
      
      override public function updatePropertyByBuff(param1:Number, param2:String) : void
      {
         super.updatePropertyByBuff(param1,param2);
      }
      
      public function get equipments() : Equipment
      {
         return _equipments;
      }
      
      override public function get allhpMax() : Number
      {
         return Math.round(this.hpMax + getBuffProperty("hpMax"));
      }
      
      override public function get allreHP() : Number
      {
         return this.reHP + getBuffProperty("reHP");
      }
      
      override public function get allmpMax() : Number
      {
         return Math.round(this.mpMax + getBuffProperty("mpMax"));
      }
      
      override public function get allatk() : Number
      {
         var _loc1_:int = Math.round(this.atk + getBuffProperty("atk"));
         if(Boolean(entityAtkFunc))
         {
            _loc1_ = entityAtkFunc(_loc1_);
         }
         return _loc1_;
      }
      
      override public function get allphyDef() : Number
      {
         return int(Math.round(this.phyDef + getBuffProperty("phyDef")));
      }
      
      override public function get allhit() : Number
      {
         return this.hit + getBuffProperty("hit");
      }
      
      override public function get alldodge() : Number
      {
         return this.dodge + getBuffProperty("dodge");
      }
      
      override public function get allcritical() : Number
      {
         return this.critical + getBuffProperty("critical");
      }
      
      override public function get alltoughness() : Number
      {
         return this.toughness + getBuffProperty("toughness");
      }
      
      override public function get alllucky() : Number
      {
         return this.lucky + getBuffProperty("lucky");
      }
      
      override public function get allguardian() : Number
      {
         return this.guardian + getBuffProperty("guardian");
      }
      
      override public function get allreMP() : Number
      {
         return this.reMP + getBuffProperty("reMP");
      }
      
      override protected function doInAdvanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.doInAdvanceTime(param1);
         updateSkillcd(param1);
         updateWingSkillcd(param1);
         if(this.isUsingWuShuan)
         {
            _loc2_ = 15;
            if(this.configVo.xpMaxTime > 0)
            {
               _loc2_ = this.configVo.xpMaxTime;
            }
            this.xp -= this.xpMax / _loc2_ * param1;
            if(this.xp < 0)
            {
               this.isUsingWuShuan = false;
               this.xp = 0;
            }
         }
         if(this.isMonsterTransforming)
         {
            this.endurance -= param1;
            if(this.endurance <= 0)
            {
               this.endurance = 0;
            }
         }
      }
      
      private function updateSkillcd(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:* = null;
         var _loc4_:int = 0;
         for each(_loc2_ in this.configVo.skills)
         {
            _loc2_.advanceTime(param1);
            if(this.isQc || this.isPvP)
            {
               _loc2_.getpkCDPer();
            }
            else if(this.isFightWorldBoss)
            {
               _loc2_.getworldBossCDPer();
            }
            else
            {
               _loc2_.getCDPer();
            }
            if(param1 == 99)
            {
               _loc2_.skillDefaultRatio = 0;
               _loc2_.cdRatio = 0;
               _loc2_.buffLevel = 0;
               if(_loc2_.subs && _loc2_.subs.length > 0)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.subs.length)
                  {
                     _loc2_.subs[_loc4_].buffLevel = 0;
                     _loc4_++;
                  }
               }
            }
         }
         if(propSkills)
         {
            for each(_loc2_ in this.propSkills)
            {
               _loc2_.advanceTime(param1);
               _loc2_.getCDPer();
            }
         }
      }
      
      private function updateTakeSkillCd() : void
      {
         for each(var _loc1_:TakeSkillParam in takeSkills)
         {
            if(_loc1_)
            {
               _loc1_.curCd = 0;
            }
         }
      }
      
      private function updateWingSkillcd(param1:Number) : void
      {
         var _loc2_:Object = this.getWingSkill();
         if(_loc2_)
         {
            _loc2_.currCd -= param1;
            if(_loc2_.currCd <= 0)
            {
               _loc2_.currCd = 0;
            }
            _loc2_.cdPer = (_loc2_.cd - _loc2_.currCd) / _loc2_.cd;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = 1;
         if(this.isQc || this.isPk)
         {
            _loc2_ = CommonConfig.pkHpMaxQualificationIndex;
         }
         if(this.isPetPk)
         {
            _loc2_ = CommonConfig.petpkHpMaxQualificationIndex;
         }
         if(this.isPetBrawl)
         {
            _loc2_ = CommonConfig.petBattleHpMaxQualificationIndex;
         }
         if(this.isPvP2)
         {
            _loc2_ = CommonConfig.PVP2reHpQualificationIndex;
         }
         else if(this.isPvP || this.isQc)
         {
            _loc2_ = CommonConfig.PVPreHpQualificationIndex;
         }
         if(this.getCanAddHp())
         {
            _loc1_ = this.allreHP * _loc2_;
            if(_loc1_ > 0)
            {
               _loc1_ = this.getHpValue(_loc1_);
            }
            updateHP(_loc1_,false,"doin1sec");
         }
         updateMp(this.allreMP,false,"doin1sec");
         updateEndurance();
      }
      
      private function updateEndurance() : void
      {
         if(this.enduranceMax > 0)
         {
            if(this.reEndurance > 0)
            {
               this.endurance += this.reEndurance;
               if(this.endurance > this.enduranceMax)
               {
                  this.endurance = this.enduranceMax;
               }
            }
            else if(this.reduceEndurance > 0)
            {
               this.endurance += -this.reduceEndurance;
               if(this.endurance < 0)
               {
                  this.endurance = 0;
               }
            }
         }
      }
      
      override public function getHpValue(param1:Number) : Number
      {
         var _loc6_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc4_:Number = NaN;
         var _loc2_:Number = 0;
         var _loc5_:Number = 0;
         if(!this.reduceHPBuff)
         {
            this.reduceHPBuff = [];
         }
         _loc6_ = 0;
         while(_loc6_ < this.reduceHPBuff.length)
         {
            _loc3_ = this.reduceHPBuff[_loc6_];
            _loc2_ += _loc3_.attributeV1;
            SimpleTextLog.getIns().log2("rbuff=" + _loc3_.config.id,_loc3_.config.name,"v1=" + _loc2_);
            _loc6_++;
         }
         if(_loc2_ != 0)
         {
            _loc4_ = 1 + _loc2_;
            if(_loc4_ < 0)
            {
               _loc4_ = 0;
            }
            param1 *= _loc4_;
         }
         return param1;
      }
      
      override public function updateHP(param1:Number, param2:Boolean, param3:String) : void
      {
         var _loc4_:Number = NaN;
         if(isDie || useHurtNum > 0 || configVo && configVo.superMan || this._notUpdateHp)
         {
            return;
         }
         if(isUnionBossFriend)
         {
            return;
         }
         if(param1 > 0)
         {
            _loc4_ = param1;
            if(hp + param1 >= allhpMax)
            {
               _loc4_ = allhpMax - hp;
            }
            if(this.isPetPk)
            {
               GameFrame.battleModelManager.logPetPkAddHP(this,_loc4_);
            }
         }
         hp += param1;
         if(param1 < 0)
         {
            this._totalLoastHpPercent += -param1 / allhpMax;
         }
         if(this.keepPercentHp > 0)
         {
            if(this.hp / this.allhpMax < this.keepPercentHp)
            {
               this.hp = this.allhpMax * this.keepPercentHp;
               this._notUpdateHp = true;
               this.lockHP = true;
            }
         }
         if(hp >= allhpMax)
         {
            hp = allhpMax;
         }
         else if(hp <= 0)
         {
            hp = 0;
            isDie = true;
            if(this.isKeep1hpOnDead)
            {
               hp = 1;
               isDie = false;
               this._notUpdateHp = true;
               this.isInhp1 = true;
            }
         }
         if(param1 < 0)
         {
            if(this.hpLoseDict)
            {
               this.hpLoseDict.push(param1);
            }
         }
      }
      
      override public function updateMp(param1:Number, param2:Boolean, param3:String) : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:int = 0;
         var _loc6_:Number = NaN;
         var _loc9_:GameObject = null;
         var _loc5_:CharEntity = null;
         if(param1 < 0)
         {
            if(!this.MP2HPBuff)
            {
               this.MP2HPBuff = [];
            }
            _loc7_ = 0;
            _loc8_ = 0;
            _loc10_ = 0;
            while(_loc10_ < this.MP2HPBuff.length)
            {
               _loc7_ += BuffVO(this.MP2HPBuff[_loc10_]).attributeV1;
               _loc8_ += BuffVO(this.MP2HPBuff[_loc10_]).attributeV3;
               _loc10_++;
            }
            if(isNaN(_loc7_))
            {
               _loc7_ = 0;
            }
            if(isNaN(_loc8_))
            {
               _loc8_ = 0;
            }
            if(_loc7_ != 0 || _loc8_ != 0)
            {
               _loc6_ = param1 * _loc7_ * -1 + _loc8_;
               _loc9_ = GameFrame.battleModelManager.getEntityByUserVo(this);
               if(_loc9_)
               {
                  _loc5_ = _loc9_.getComponent(CharEntity) as CharEntity;
                  if(_loc5_)
                  {
                     this.updateHP(_loc6_,true,"MP2HPBuff");
                     CommandModelManager.showAddHpNumber(_loc5_,_loc6_,null);
                  }
               }
            }
         }
         var _loc4_:Boolean = true;
         param1 = Math.ceil(param1);
         this.mp += param1;
         if(mp >= allmpMax)
         {
            mp = allmpMax;
            _loc4_ = false;
         }
         else if(mp <= 0)
         {
            mp = 0;
            _loc4_ = false;
         }
      }
      
      public function updateAllSkill(param1:Object) : void
      {
         this._skillLevels = param1;
         updateSKillconfig();
      }
      
      private function updateSKillconfig() : void
      {
         var _loc3_:int = 0;
         for(var _loc1_:String in _skillLevels)
         {
            for each(var _loc2_:SkillConfigVO in this.configVo.skills)
            {
               if(int(_loc1_) == _loc2_.id)
               {
                  _loc2_.level = _skillLevels[_loc1_];
                  if(_loc2_.subs.length > 0)
                  {
                     _loc3_ = 0;
                     while(_loc3_ < _loc2_.subs.length)
                     {
                        if(_loc2_.subs[_loc3_])
                        {
                           _loc2_.subs[_loc3_].level = _loc2_.level;
                        }
                        _loc3_++;
                     }
                  }
                  break;
               }
            }
         }
      }
      
      override public function ReSet() : void
      {
         super.ReSet();
         for each(var _loc1_:SkillConfigVO in this.propSkills)
         {
            if(_loc1_.type != 999)
            {
               _loc1_.curCd = 0;
            }
         }
      }
      
      public function clearTransBossCD() : void
      {
         if(this.propSkills)
         {
            for each(var _loc1_:SkillConfigVO in this.propSkills)
            {
               if(_loc1_.type == 999)
               {
                  _loc1_.curCd = 0;
               }
            }
         }
      }
      
      public function updateSkill(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            _skillLevels[_loc2_] = param1[_loc2_];
         }
         updateSKillconfig();
      }
      
      public function getAllSkillConfig() : Vector.<SkillConfigVO>
      {
         var _loc3_:Vector.<SkillConfigVO> = new Vector.<SkillConfigVO>();
         for(var _loc1_:String in _skillLevels)
         {
            for each(var _loc2_:SkillConfigVO in this.configVo.skills)
            {
               if(int(_loc1_) == _loc2_.id)
               {
                  _loc3_.push(_loc2_);
                  break;
               }
            }
         }
         return _loc3_;
      }
      
      override public function getSkillConfigByID(param1:int) : SkillConfigVO
      {
         for each(var _loc2_:SkillConfigVO in this.configVo.skills)
         {
            if(param1 == _loc2_.id)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getSkillConfigByPropID(param1:int) : SkillConfigVO
      {
         for each(var _loc2_:SkillConfigVO in this.propSkills)
         {
            if(param1 == _loc2_.id)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setTakeSkill(param1:int, param2:int, param3:String) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc7_:Object = null;
         var _loc9_:MonsterCardLevelVo = null;
         var _loc5_:Object = null;
         var _loc8_:Array = null;
         if(param3 == "aoyiSkill")
         {
            this.setTakeSkill(param1,param2,"skillXp");
         }
         if(!_takeSkills)
         {
            _takeSkills = new Dictionary();
         }
         var _loc6_:Dictionary = this.takeSkills;
         if(param1 > 0)
         {
            _loc6_[param3] = new TakeSkillParam(param3,param1,param2);
         }
         else if(param2 > 0)
         {
            if(!this.propSkills)
            {
               this.propSkills = new Vector.<SkillConfigVO>();
            }
            _loc6_[param3] = new TakeSkillParam(param3,param1,param2);
            _loc4_ = new SkillConfigVO();
            _loc4_.cdRatio = 0;
            _loc4_.skillDefaultRatio = 0;
            _loc4_.level = 0;
            _loc4_.id = param2;
            _loc7_ = ItemVoManager.getIns().getConfigVoById(param2);
            _loc4_.cd = new <Number>[_loc7_.cd];
            _loc4_.pkCD = new <Number>[_loc7_.cd];
            _loc4_.worldBossCD = new <Number>[_loc7_.cd];
            _loc4_.curCd = 0;
            if(_loc7_ && _loc7_.propType == 2000)
            {
               _loc4_.type = 999;
               _loc9_ = MCardManager.getIns().getMonsterCardLevelVo(param2);
               if(_loc9_)
               {
                  _loc4_.cd = new <Number>[_loc9_.cd];
                  _loc4_.pkCD = new <Number>[_loc9_.cd];
                  _loc4_.worldBossCD = new <Number>[_loc9_.cd];
               }
            }
            else if(_loc7_ && _loc7_.propType == 1043)
            {
               _loc4_.type = 999;
               _loc5_ = MonsterRoleProxy.getConfigObjectById(0);
               _loc8_ = _loc5_.cardTime.split(";");
               if(_loc9_)
               {
                  _loc4_.cd = new <Number>[_loc8_[0]];
                  _loc4_.pkCD = new <Number>[_loc8_[0]];
                  _loc4_.worldBossCD = new <Number>[_loc8_[0]];
               }
            }
            else if(_loc7_ && _loc7_.propType == 2100)
            {
               _loc4_.type = 999;
            }
            this.propSkills.push(_loc4_);
         }
         else
         {
            delete _loc6_[param3];
         }
      }
      
      public function clearTakeSkill() : void
      {
         if(!_takeSkills)
         {
            _takeSkills = new Dictionary();
         }
         if(this.propSkills)
         {
            this.propSkills.length = 0;
         }
         var _loc2_:Dictionary = takeSkills;
         for(var _loc1_:String in _loc2_)
         {
            delete _takeSkills[_loc1_];
         }
      }
      
      public function clearTakeItem() : void
      {
         var _loc3_:TakeSkillParam = null;
         if(!_takeSkills)
         {
            _takeSkills = new Dictionary();
         }
         if(this.propSkills)
         {
            this.propSkills.length = 0;
         }
         var _loc2_:Dictionary = takeSkills;
         for(var _loc1_:String in _loc2_)
         {
            _loc3_ = _loc2_[_loc1_];
            if(_loc3_.isItem())
            {
               delete _takeSkills[_loc1_];
            }
         }
      }
      
      public function setTakeAttack() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         _loc2_ = 0;
         while(_loc2_ < ActionState.ATTACK_NAMES.length)
         {
            _loc1_ = ActionState.ATTACK_NAMES[_loc2_];
            if(this.configVo.hasOwnProperty(_loc1_))
            {
               this.setTakeSkill(this.configVo[_loc1_],-1,_loc1_);
            }
            _loc2_++;
         }
         this.setTakeSkill(this.configVo["protectSkill"],-1,"protect");
      }
      
      override public function get isTransforming() : Boolean
      {
         return _prev;
      }
      
      public function get prev() : Object
      {
         return this._prev;
      }
      
      public function savePrev() : void
      {
         _prev = {};
         _prev.config = this.configVo;
         _prev.takeSkill = new Dictionary();
         for(var _loc1_:String in takeSkills)
         {
            _prev.takeSkill[_loc1_] = new TakeSkillParam(_loc1_,takeSkills[_loc1_].skid,takeSkills[_loc1_].itemId);
         }
      }
      
      override public function TransformingBack() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         var _loc6_:TakeSkillParam = null;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:TakeSkillParam = null;
         _loc3_ = null;
         if(isTransforming)
         {
            super.TransformingBack();
            for each(var _loc5_:SkillConfigVO in this.configVo.skills)
            {
               _loc5_.skillDefaultRatio = 0;
            }
            this.configVo = _prev.config;
            _loc2_ = {};
            _loc1_ = {};
            for each(_loc6_ in this.takeSkills)
            {
               if(_loc6_ && _loc6_.isItem())
               {
                  _loc3_ = this.getSkillConfigByPropID(_loc6_.itemId);
                  if(_loc3_)
                  {
                     _loc2_[_loc6_.itemId] = _loc3_.curCd;
                  }
                  _loc1_[_loc6_.acname] = _loc6_.master;
               }
            }
            clearTakeSkill();
            for each(var _loc7_:TakeSkillParam in _prev.takeSkill)
            {
               setTakeSkill(_loc7_.skid,_loc7_.itemId,_loc7_.acname);
               _loc4_ = this.getTakeSkillByAc(_loc7_.acname);
               _loc6_ = _loc7_;
               if(_loc6_ && _loc6_.isItem())
               {
                  _loc3_ = this.getSkillConfigByPropID(_loc6_.itemId);
                  if(_loc3_ && _loc2_.hasOwnProperty(_loc6_.itemId))
                  {
                     _loc3_.curCd = _loc2_[_loc6_.itemId];
                  }
                  if(_loc4_ && _loc1_[_loc6_.acname])
                  {
                     _loc4_.setMaster(_loc1_[_loc6_.acname]);
                  }
               }
            }
         }
         _prev = null;
      }
      
      public function get realTakeSkill() : Dictionary
      {
         if(isTransforming)
         {
            return _prev.takeSkill;
         }
         return this.takeSkills;
      }
      
      public function updateKey() : void
      {
         var _loc1_:UserVO = this;
         if(ps == 1)
         {
            _loc1_.keyBoard.setKey(87,"walkUp");
            _loc1_.keyBoard.setKey(65,"walkLeft");
            _loc1_.keyBoard.setKey(83,"walkDown");
            _loc1_.keyBoard.setKey(68,"walkRight");
            _loc1_.keyBoard.setKey(74,"attack1");
            _loc1_.keyBoard.setKey(75,"jumpNormal");
            _loc1_.keyBoard.setKey(32,ActionState.WU_SHUAN);
            _loc1_.keyBoard.setKey(72,"magicWeapon");
            _loc1_.keyBoard.setKey(70,"PET_BACK");
            _loc1_.keyBoard.setKey(89,"skill1");
            _loc1_.keyBoard.setKey(85,"skill2");
            _loc1_.keyBoard.setKey(73,"skill3");
            _loc1_.keyBoard.setKey(79,"skill4");
            _loc1_.keyBoard.setKey(76,"skill5");
            _loc1_.keyBoard.setKey(80,"aoyiSkill");
            _loc1_.keyBoard.setKey(90,"HORSE");
            _loc1_.keyBoard.setKey(81,"Item1");
            _loc1_.keyBoard.setKey(69,"Item2");
            _loc1_.keyBoard.setKey(82,"WingSkill");
         }
         else if(ps == 2)
         {
            _loc1_.keyBoard.setKey(38,"walkUp");
            _loc1_.keyBoard.setKey(37,"walkLeft");
            _loc1_.keyBoard.setKey(40,"walkDown");
            _loc1_.keyBoard.setKey(39,"walkRight");
            _loc1_.keyBoard.setKey(97,"attack1");
            _loc1_.keyBoard.setKey(98,"jumpNormal");
            _loc1_.keyBoard.setKey(96,ActionState.WU_SHUAN);
            _loc1_.keyBoard.setKey(103,"magicWeapon");
            _loc1_.keyBoard.setKey(70,"PET_BACK");
            _loc1_.keyBoard.setKey(99,"skill1");
            _loc1_.keyBoard.setKey(100,"skill2");
            _loc1_.keyBoard.setKey(101,"skill3");
            _loc1_.keyBoard.setKey(102,"skill4");
            _loc1_.keyBoard.setKey(104,"skill5");
            _loc1_.keyBoard.setKey(80,"aoyiSkill");
            _loc1_.keyBoard.setKey(105,"HORSE");
            _loc1_.keyBoard.setKey(107,"Item1");
            _loc1_.keyBoard.setKey(109,"Item2");
            _loc1_.keyBoard.setKey(110,"WingSkill");
         }
      }
      
      public function setkey2() : void
      {
         var _loc1_:UserVO = this;
         _loc1_.keyBoard2 = new KeySetVO();
         if(ps == 1)
         {
            _loc1_.keyBoard2.setKey(38,"walkUp");
            _loc1_.keyBoard2.setKey(37,"walkLeft");
            _loc1_.keyBoard2.setKey(40,"walkDown");
            _loc1_.keyBoard2.setKey(39,"walkRight");
            _loc1_.keyBoard2.setKey(97,"attack1");
            _loc1_.keyBoard2.setKey(98,"jumpNormal");
            _loc1_.keyBoard2.setKey(96,ActionState.WU_SHUAN);
            _loc1_.keyBoard2.setKey(103,"magicWeapon");
            _loc1_.keyBoard2.setKey(70,"PET_BACK");
            _loc1_.keyBoard2.setKey(99,"skill1");
            _loc1_.keyBoard2.setKey(100,"skill2");
            _loc1_.keyBoard2.setKey(101,"skill3");
            _loc1_.keyBoard2.setKey(102,"skill4");
            _loc1_.keyBoard2.setKey(104,"skill5");
            _loc1_.keyBoard2.setKey(80,"aoyiSkill");
            _loc1_.keyBoard2.setKey(105,"HORSE");
            _loc1_.keyBoard2.setKey(107,"Item1");
            _loc1_.keyBoard2.setKey(109,"Item2");
            _loc1_.keyBoard2.setKey(110,"WingSkill");
         }
         else if(ps == 2)
         {
            _loc1_.keyBoard2.setKey(87,"walkUp");
            _loc1_.keyBoard2.setKey(65,"walkLeft");
            _loc1_.keyBoard2.setKey(83,"walkDown");
            _loc1_.keyBoard2.setKey(68,"walkRight");
            _loc1_.keyBoard2.setKey(74,"attack1");
            _loc1_.keyBoard2.setKey(75,"jumpNormal");
            _loc1_.keyBoard2.setKey(32,ActionState.WU_SHUAN);
            _loc1_.keyBoard2.setKey(72,"magicWeapon");
            _loc1_.keyBoard2.setKey(70,"PET_BACK");
            _loc1_.keyBoard2.setKey(89,"skill1");
            _loc1_.keyBoard2.setKey(85,"skill2");
            _loc1_.keyBoard2.setKey(73,"skill3");
            _loc1_.keyBoard2.setKey(79,"skill4");
            _loc1_.keyBoard2.setKey(76,"skill5");
            _loc1_.keyBoard2.setKey(80,"aoyiSkill");
            _loc1_.keyBoard2.setKey(90,"HORSE");
            _loc1_.keyBoard2.setKey(81,"Item1");
            _loc1_.keyBoard2.setKey(69,"Item2");
            _loc1_.keyBoard2.setKey(82,"WingSkill");
         }
      }
      
      public function delKey2() : void
      {
         if(this.keyBoard2)
         {
            this.keyBoard2.flagDelete();
         }
         this.keyBoard2 = null;
      }
      
      override public function cloneToObject() : Object
      {
         var _loc2_:Object = super.cloneToObject();
         _loc2_.skill = {};
         _loc2_.keyboard = {};
         for each(var _loc1_:TakeSkillParam in this.takeSkills)
         {
            if(_loc1_.isSkill())
            {
               _loc2_.skill[_loc1_.skid] = getSkillConfigByID(_loc1_.skid).level;
               _loc2_.keyboard[_loc1_.acname] = _loc1_.skid;
            }
         }
         _loc2_.buffs = null;
         return _loc2_;
      }
      
      public function cloneToPK(param1:UserVO) : UserVO
      {
         this.equip = param1.equip;
         this.equipments = param1.equipments;
         return this;
      }
      
      public function cloneToObjectAI() : Object
      {
         var _loc2_:Object = this.cloneToObject();
         _loc2_.skill = {};
         _loc2_.keyboard = {};
         for each(var _loc1_:TakeSkillParam in this.takeSkills)
         {
            if(_loc1_.isSkill())
            {
               _loc2_.skill[_loc1_.skid] = getSkillConfigByID(_loc1_.skid).level;
               _loc2_.keyboard[_loc1_.acname] = _loc1_.skid;
            }
         }
         for each(var _loc3_:SkillConfigVO in this.configVo.skills)
         {
            _loc2_.skill[_loc3_.id] = Math.ceil(_loc2_.level / 5);
            _loc2_.keyboard[_loc3_.actionName] = _loc3_.id;
         }
         return _loc2_;
      }
      
      public function getPower(param1:Boolean) : Number
      {
         var _loc2_:Number = this.currPowerNum;
         var _loc3_:Number = this.hurtPowerNum;
         if(param1)
         {
            _loc2_ = _loc3_;
         }
         return _loc2_;
      }
      
      public function UpdatePower(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffVO = null;
         if(this.canNotUpdatePower)
         {
            return;
         }
         if(this.buffs)
         {
            _loc3_ = 0;
            while(_loc3_ < this.buffs.length)
            {
               _loc2_ = this.buffs[_loc3_];
               if(_loc2_ && _loc2_.config.type == 136)
               {
                  param1 *= 1 + _loc2_.config.attributeV1;
                  if(!SimpleTextLog.Close)
                  {
                     SimpleTextLog.getIns().log2("被贪狼吸收灵气：玩家获得的灵气减少",param1);
                  }
               }
               _loc3_++;
            }
         }
         this.currPowerNum += param1;
         if(this.currPowerNum >= this.configVo.powerMax)
         {
            this.currPowerNum = this.configVo.powerMax;
         }
         else if(this.currPowerNum < 0)
         {
            this.currPowerNum = 0;
         }
      }
      
      public function UpdateFightPower() : void
      {
      }
      
      public function get alllightResist() : Number
      {
         return lightResist + getBuffProperty(ResistType.Types[1]);
      }
      
      public function get alldarkResist() : Number
      {
         return darkResist + getBuffProperty(ResistType.Types[2]);
      }
      
      public function get allwaterResist() : Number
      {
         return waterResist + getBuffProperty(ResistType.Types[3]);
      }
      
      public function get allfireResist() : Number
      {
         return fireResist + getBuffProperty(ResistType.Types[4]);
      }
      
      public function get allwoodResist() : Number
      {
         return woodResist + getBuffProperty(ResistType.Types[5]);
      }
      
      public function get allsoilResist() : Number
      {
         return soilResist + getBuffProperty(ResistType.Types[6]);
      }
      
      public function get allwindResist() : Number
      {
         return windResist + getBuffProperty(ResistType.Types[7]);
      }
      
      public function get allrayResist() : Number
      {
         return rayResist + getBuffProperty(ResistType.Types[8]);
      }
      
      public function ClearPropertyByFixed() : void
      {
         var _loc1_:Number = NaN;
         for(var _loc2_:String in _fixedProperty)
         {
            _loc1_ = Number(_fixedProperty[_loc2_]);
            this.updatePropertyByBuff(-_loc1_,_loc2_);
            _fixedProperty[_loc2_] = 0;
         }
      }
      
      public function UpdatePropertyByFixed(param1:Number, param2:String) : void
      {
         if(!_fixedProperty.hasOwnProperty(param2))
         {
            _fixedProperty[param2] = 0;
         }
         param1 = MathUtils.decimal(param1,2);
         _fixedProperty[param2] += param1;
         this.updatePropertyByBuff(param1,param2);
      }
      
      public function GetPropertyByFixed(param1:String) : Number
      {
         if(!_fixedProperty.hasOwnProperty(param1))
         {
            _fixedProperty[param1] = 0;
         }
         return _fixedProperty[param1];
      }
      
      override public function buildFromUVOResist(param1:*) : void
      {
         this.lightResist = param1.alllightResist;
         this.darkResist = param1.alldarkResist;
         this.waterResist = param1.allwaterResist;
         this.fireResist = param1.allfireResist;
         this.woodResist = param1.allwoodResist;
         this.soilResist = param1.allsoilResist;
         this.windResist = param1.allwindResist;
         this.rayResist = param1.allrayResist;
      }
      
      public function CloneUvoAllPropertyByTrans(param1:UserVO) : void
      {
         var _loc5_:Object = MonsterRoleProxy.getConfigObjectById(this.charId);
         var _loc4_:Array = _loc5_.hpMaxPower.split(";");
         var _loc3_:Number = Number(_loc5_.attributePower);
         var _loc2_:Number = Number(_loc5_.attributePowerAtk);
         SimpleTextLog.getIns().log2("obj.attributePower=",_loc3_);
         this.hp = param1.fightPower / 12 / _loc5_.hpMax * _loc4_[this.level - 1] + param1.allhpMax * _loc3_;
         this.hpMax = this.hp;
         _loc4_ = _loc5_.mpMaxPower.split(";");
         this.mpMax = param1.fightPower / 12 / _loc5_.mpMax * _loc4_[this.level - 1] + param1.allmpMax * _loc3_;
         this.mp = this.mpMax;
         _loc4_ = _loc5_.atkPower.split(";");
         this.atk = param1.fightPower / 12 / _loc5_.atk * _loc4_[this.level - 1] + param1.allatk * _loc2_;
         _loc4_ = _loc5_.phyDefPower.split(";");
         this.phyDef = param1.fightPower / 12 / _loc5_.phyDef * _loc4_[this.level - 1] + param1.allphyDef * _loc3_;
         _loc4_ = _loc5_.criticalPower.split(";");
         this.critical = param1.fightPower / 12 / _loc5_.critical * _loc4_[this.level - 1] + param1.allcritical * _loc3_;
         _loc4_ = _loc5_.luckyPower.split(";");
         this.lucky = param1.fightPower / 12 / _loc5_.lucky * _loc4_[this.level - 1] + param1.alllucky * _loc3_;
         _loc4_ = _loc5_.dodgePower.split(";");
         this.dodge = param1.fightPower / 12 / _loc5_.dodge * _loc4_[this.level - 1] + param1.alldodge * _loc3_;
         _loc4_ = _loc5_.toughnessPower.split(";");
         this.toughness = param1.fightPower / 12 / _loc5_.toughness * _loc4_[this.level - 1] + param1.alltoughness * _loc3_;
         _loc4_ = _loc5_.guardianPower.split(";");
         this.guardian = param1.fightPower / 12 / _loc5_.guardian * _loc4_[this.level - 1] + param1.allguardian * _loc3_;
         _loc4_ = _loc5_.reHPPower.split(";");
         this.reHP = param1.fightPower / 12 / _loc5_.reHP * _loc4_[this.level - 1] + param1.allreHP * _loc3_;
         _loc4_ = _loc5_.reMPPower.split(";");
         this.reMP = param1.fightPower / 12 / _loc5_.reMP * _loc4_[this.level - 1] + param1.allreMP * _loc3_;
         _loc4_ = _loc5_.hitPower.split(";");
         this.hit = param1.fightPower / 12 / _loc5_.hit * _loc4_[this.level - 1] + param1.allhit * _loc3_;
         this.lightResist = param1.lightResist;
         this.darkResist = param1.darkResist;
         this.waterResist = param1.waterResist;
         this.fireResist = param1.fireResist;
         this.woodResist = param1.woodResist;
         this.soilResist = param1.soilResist;
         this.windResist = param1.windResist;
         this.rayResist = param1.rayResist;
         SimpleTextLog.getIns().log2("hp=" + this.hp,"mp=" + this.mp,"atk=" + this.atk,"phydef=" + this.phyDef,"critical=" + this.critical,"lucky=" + this.lucky,"dodge=" + this.dodge,"toughness=" + this.toughness,"guardian=" + this.guardian,"rehp=" + this.reHP,"remp=" + this.reMP,"hit=" + this.hit);
      }
      
      public function addMagicTrigger(param1:Object) : void
      {
         if(!this._magicTriggers)
         {
            this._magicTriggers = [];
         }
         this._magicTriggers.push(param1);
      }
      
      public function getMagicTrigger(param1:*) : Object
      {
         var _loc2_:Object = null;
         if(!this._magicTriggers)
         {
            this._magicTriggers = [];
         }
         var _loc3_:int = 0;
         while(_loc3_ < this._magicTriggers.length)
         {
            _loc2_ = this._magicTriggers[_loc3_];
            if(_loc2_ && _loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getMagicTriggerCount(param1:Object) : int
      {
         var _loc3_:int = 0;
         if(!this._magicTriggers)
         {
            this._magicTriggers = [];
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._magicTriggers.length)
         {
            if(this._magicTriggers[_loc3_] == param1)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      override public function clearMaigcTrigger() : void
      {
         super.clearMaigcTrigger();
         this._magicTriggers = [];
      }
      
      override public function getReviveRatio() : Number
      {
         var _loc2_:ItemVo = null;
         var _loc3_:Number = NaN;
         var _loc4_:Object = null;
         var _loc1_:Number = 0;
         if(this.equipments)
         {
            _loc2_ = this.equipments.ornament;
            if(_loc2_ && (_loc2_.id == 110600001 || _loc2_.id == 110600004 || _loc2_.id == 110600006 || _loc2_.id == 110600007 || _loc2_.id == 110600011 || _loc2_.id == 110600012 || _loc2_.id == 110700003 || _loc2_.id == 110700005 || _loc2_.id == 110700007 || _loc2_.id == 110700009 || _loc2_.id == 110700011))
            {
               _loc3_ = 0;
               if(_loc2_.configVo.custom != null)
               {
                  _loc4_ = JSON.parse(_loc2_.configVo.custom).s;
                  _loc3_ = Number(_loc4_.reviveRatio);
               }
               if(isNaN(_loc3_))
               {
                  _loc3_ = 0;
               }
               _loc1_ += _loc3_;
            }
         }
         return _loc1_;
      }
      
      public function getRingLuMo() : Array
      {
         var _loc1_:SkillConfigVO = null;
         var _loc6_:EquipmentVo = null;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:* = null;
         if(!this.equipments)
         {
            return null;
         }
         var _loc5_:ItemVo = this.equipments.ornament;
         var _loc4_:Array = [7000700,7000710,7000720,7000730,7000740,7000750,7000760,7000770,7000780,7000790,7000791,7000792,7000793,7000794,7000795];
         if(_loc5_)
         {
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc5_.id) as EquipmentVo;
            _loc2_ = _loc6_.skillId;
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc7_ = int(_loc2_[_loc8_]);
               if(_loc4_.indexOf(_loc7_) > -1)
               {
                  _loc1_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc7_);
                  return _loc1_.getMybuff();
               }
               _loc8_++;
            }
         }
         return null;
      }
      
      public function cloneResist(param1:RoleConfigVO) : void
      {
         this.lightResist = param1.lightResist;
         this.darkResist = param1.darkResist;
         this.waterResist = param1.waterResist;
         this.fireResist = param1.fireResist;
         this.woodResist = param1.woodResist;
         this.soilResist = param1.soilResist;
         this.windResist = param1.windResist;
         this.rayResist = param1.rayResist;
      }
      
      public function traceProperty() : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("属性打印：","name=" + name,"level=" + this.level,"hp=" + this.hp,"mp=" + this.mp,"\n","atk=" + this.allatk,"phydef=" + this.allphyDef,"critical=" + this.allcritical,"\n","lucky=" + this.alllucky,"dodge=" + this.alldodge,"toughness=" + this.alltoughness,"\n","guardian=" + this.allguardian,"rehp=" + this.allreHP,"remp=" + this.allreMP,"hit=" + this.allhit,"\n","dark=" + this.alldarkResist,"fire=" + this.allfireResist,"water=" + this.allwaterResist,"wind=" + this.allwindResist,"wood=" + this.allwoodResist,"light=" + this.alllightResist,"soil=" + this.allsoilResist,"lray=" + this.allrayResist);
         }
      }
      
      private function initWingSkill() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:SkillConfigVO = null;
         if(!this.equipments)
         {
            return;
         }
         var _loc1_:ItemVo = this.equipments.wing;
         if(_loc1_)
         {
            _loc3_ = _loc1_.wingSkillId;
            _loc3_ = int(this.wingSkill || _loc3_);
            if(_loc3_ > 0)
            {
               _loc4_ = 0;
               _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_);
               _loc4_ = _loc2_.cd[1];
               this._wingSkillObj = {
                  "skillId":_loc3_,
                  "cd":_loc4_,
                  "currCd":_loc4_,
                  "cdPer":0
               };
            }
         }
      }
      
      override public function getWingSkill() : Object
      {
         super.getWingSkill();
         return this._wingSkillObj;
      }
      
      override public function updateWingSkill() : void
      {
         var _loc1_:ItemVo = null;
         var _loc2_:int = 0;
         if(this._wingSkillObj)
         {
            _loc1_ = this.equipments.wing;
            if(_loc1_)
            {
               _loc2_ = _loc1_.wingSkillId;
               _loc2_ = int(this.wingSkill || _loc2_);
               if(_loc2_ > 0)
               {
                  if(_loc2_ != this._wingSkillObj.skillId)
                  {
                     this.initWingSkill();
                  }
               }
               else
               {
                  this.removeWingSkill();
               }
            }
            else
            {
               this.removeWingSkill();
            }
         }
         else
         {
            this.initWingSkill();
         }
      }
      
      override public function removeWingSkill() : void
      {
         super.removeWingSkill();
         this._wingSkillObj = null;
      }
      
      private function addRemoveSecretSkillValue(param1:*, param2:int) : void
      {
         var _loc4_:Object = null;
         var _loc6_:Object = null;
         var _loc5_:ItemVo = null;
         for(var _loc3_:String in param1)
         {
            _loc4_ = param1[_loc3_];
            for(var _loc7_:String in _loc4_)
            {
               _loc6_ = _loc4_[_loc7_];
               if(_loc6_.equip == 1)
               {
                  _loc5_ = new ItemVo();
                  _loc5_.buildFromObject(_loc6_);
                  updateItemHandler(_loc5_,param2);
               }
            }
         }
      }
      
      public function updateSecretSkill(param1:Object) : void
      {
         if(this.secretSkill)
         {
            addRemoveSecretSkillValue(this.secretSkill,-1);
         }
         this.secretSkill = param1;
         addRemoveSecretSkillValue(this.secretSkill,1);
      }
      
      override public function getSecretSkillBySkillId(param1:int) : Array
      {
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         if(this.secretSkill && this.secretSkill[param1])
         {
            _loc3_ = [];
            _loc4_ = this.secretSkill[param1];
            for(var _loc2_:int in _loc4_)
            {
               if(_loc4_[_loc2_].equip == 1)
               {
                  _loc3_.push(_loc4_[_loc2_]);
               }
            }
            return _loc3_;
         }
         return null;
      }
      
      public function getbaoJiRate() : Number
      {
         return this.getBuffProperty("addBaoJiRate");
      }
      
      public function getHurtBaoJIRate() : Number
      {
         var _loc1_:* = undefined;
         var _loc3_:int = 0;
         var _loc2_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < this.buffs.length)
         {
            if(buffs[_loc3_].type == 123)
            {
               _loc2_ += buffs[_loc3_].attributeV1;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function isAllReady() : Boolean
      {
         if(this.isPetBrawl)
         {
            return true;
         }
         return false;
      }
      
      public function getYJDogOtherMid() : int
      {
         var _loc1_:UserVO = null;
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:Object = null;
         var _loc2_:Array = null;
         if(this.charId == 2024 || this.charId == 2094)
         {
            _loc1_ = this;
            _loc5_ = -1;
            if(_loc1_.isInXingDou)
            {
               _loc5_ = _loc1_.ps;
               _loc1_ = null;
            }
            _loc4_ = UserModelManager.getIns().getCurrPlayerEquipIds(_loc1_,_loc5_).fashionIds;
            try
            {
               if(typeof this.configVo.custom == "string")
               {
                  _loc3_ = JSON.parse(this.configVo.custom as String);
                  this.configVo.custom = _loc3_.s;
               }
               _loc2_ = this.configVo.custom.change2034.originalFashionIds;
               _loc2_.sort(16);
               _loc4_.sort(16);
               if(_loc2_.join() == _loc4_.join())
               {
                  return this.configVo.custom.change2034.monsterId;
               }
            }
            catch(error:Error)
            {
            }
         }
         return 0;
      }
   }
}

