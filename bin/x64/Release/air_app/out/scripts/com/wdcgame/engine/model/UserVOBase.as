package com.wdcgame.engine.model
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.entitys.IEntity;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class UserVOBase extends VoBasic
   {
      
      private static var _EID:int = 0;
      
      public var userId:Number;
      
      public var Id:Number = getEID();
      
      public var entityId:Object;
      
      public var name:String;
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public var id:String;
      
      public var charId:int;
      
      public var action:uint;
      
      public var namelenth:int;
      
      public var proType:int;
      
      public var level:int;
      
      public var exp:int;
      
      public var money:Number;
      
      public var dynamic:int;
      
      public var strength:int;
      
      public var intelligence:int;
      
      public var constitution:int;
      
      public var hpMax:Number = 10;
      
      public var hp:Number = 10;
      
      public var mpMax:Number;
      
      public var mp:Number;
      
      public var atk:Number;
      
      public var phyDef:Number;
      
      public var magRes:Number = 0;
      
      public var reduceMagDef:Number = 0;
      
      public var hit:Number = 0;
      
      public var dodge:Number = 0;
      
      public var critical:Number = 0;
      
      public var toughness:Number = 0;
      
      public var lucky:Number = 0;
      
      public var guardian:Number = 0;
      
      public var reHP:int;
      
      public var reMP:int;
      
      public var countXP:int;
      
      public var reXP:int;
      
      public var addDamage:int;
      
      public var subDamage:int;
      
      public var fightPower:int;
      
      public var fightPowerOld:Number;
      
      public var fightPowerCorrection:Number;
      
      public var type:String;
      
      public var endurance:Number;
      
      public var enduranceMax:int;
      
      public var reEndurance:int;
      
      public var reduceEndurance:int;
      
      public var criticalGrowUp:int;
      
      public var protectPoint:int;
      
      public var nowProScore:int;
      
      public var nowProScorePrev:int;
      
      public var passiveProScore:int;
      
      public var todayTime:int;
      
      public var boss:int;
      
      public var dodgeNum:int;
      
      public var hurtNum:int;
      
      public var hitNum:int;
      
      public var hitCombo:int;
      
      public var hitComboMax:int;
      
      public var nowSkillHit:int = 0;
      
      public var loseHP:int;
      
      public var remainHp:int;
      
      public var baoJiNum:int;
      
      public var hurtSkills:Dictionary;
      
      public var AttackSpeed:int;
      
      public var walkSpeed:Number;
      
      public var walkSpeedOld:Number;
      
      public var oldProperty:Object;
      
      private var _shortName:String = "";
      
      private var _preName:String = "";
      
      public var beforeHetiAttr:Object;
      
      public var isTeam:Boolean;
      
      public var isFriend:Boolean;
      
      public var isEnemy:Boolean;
      
      public var isPk:Boolean;
      
      public var isPetPk:Boolean;
      
      public var isPetTower:Boolean;
      
      public var isPKSelf:Boolean;
      
      public var isPetBrawl:Boolean;
      
      public var isPetBrawlMe:Boolean;
      
      public var isMultiple:Boolean;
      
      public var isRobot:Boolean;
      
      public var lightResist:Number = 0;
      
      public var darkResist:Number = 0;
      
      public var waterResist:Number = 0;
      
      public var fireResist:Number = 0;
      
      public var woodResist:Number = 0;
      
      public var soilResist:Number = 0;
      
      public var windResist:Number = 0;
      
      public var rayResist:Number = 0;
      
      public var isPvP:Boolean;
      
      public var isPvP2:Boolean;
      
      public var equip:*;
      
      private var _campId:int;
      
      public var reduceDMG:Number = 0;
      
      public var petSprit:int;
      
      public var loginTime:Number;
      
      public var followTargetId:Number;
      
      public var dieHasTime:int;
      
      public var fight_powers:int;
      
      public var ps:int;
      
      public var teamPs:int;
      
      public var vip:int;
      
      public var battleWatcher:Boolean;
      
      public var totalHurtDamage:int = 0;
      
      public var jy:Boolean;
      
      public var isDie:Boolean;
      
      public var exit:Boolean;
      
      public var lastHurtedTime:Number;
      
      public var xp:int;
      
      public var xpMax:int;
      
      public var hatred:Dictionary;
      
      public var hpLoseDict:Array;
      
      public var totalPowers:int;
      
      public var configVo:ManConfigVO;
      
      public var keyBoard:KeySetVO = new KeySetVO();
      
      public var keyBoard2:KeySetVO;
      
      public var awakenPoint1:int;
      
      public var awakenPoint2:int;
      
      public var roleName:String;
      
      public var kindName:String;
      
      private var _totalTime:Number;
      
      private var _nowTime:Number = 0;
      
      private var _exp:int;
      
      private var clearStage:int;
      
      public var isUsingWuShuan:Boolean;
      
      public var isRun:Boolean;
      
      public var isMagic:Boolean;
      
      public var parent:UserVOBase;
      
      public var protectedData:Object;
      
      public var superArmor:Boolean;
      
      public var fps:int = 30;
      
      public var isSummon:Boolean;
      
      public var isMe:Boolean;
      
      private var _childrens:Vector.<UserVOBase> = new Vector.<UserVOBase>();
      
      public var dead:Boolean;
      
      private var _buffProperty:Object = {};
      
      protected var _takeSkills:Dictionary;
      
      public var isHide:Boolean;
      
      public var isTake:Boolean;
      
      public var useHurtNum:int;
      
      public var currHurtNum:int;
      
      public var minHp:int = 0;
      
      public var isKillBySelf:Boolean;
      
      public var addXpUservo:UserVOBase;
      
      public var addXpUservoRatio:Number = 1;
      
      public var addXiXueUservo:UserVOBase;
      
      public var addXiMpUservo:UserVOBase;
      
      public var isQc:Boolean;
      
      public var showValueOnHead:Boolean = true;
      
      private var _canAddHp:Boolean = true;
      
      public var isFightWorldBoss:Boolean;
      
      public var isUnionBoss:Boolean;
      
      public var isWorldBoss:Boolean;
      
      public var isInUseProtectArmor:Boolean;
      
      public var noAddEnvBuff:Boolean;
      
      public var reduceHPBuff:Array = [];
      
      public var MP2HPBuff:Array = [];
      
      public var isMonsterTransforming:Boolean;
      
      public var isNotJoinBattle:Boolean;
      
      public var otherData:Object;
      
      public var hitDamage:Array = [];
      
      public var rid:*;
      
      public var addHP:Number;
      
      public var isTeacher:Boolean;
      
      public var isInXingDou:Boolean;
      
      public var currBoss:UserVOBase;
      
      public var haloState:int;
      
      public var haloResult:Object;
      
      public var is2p:Boolean;
      
      public var haloId:Number;
      
      public var haloFacadeId:Number;
      
      public var screen:int = -1;
      
      private var _prevWingCurrCd:int = -1;
      
      public var secretSkillTag:int = 0;
      
      public var addPowerUservo:UserVOBase;
      
      public var calHitcomboxAddUserVo:UserVOBase;
      
      public var noSkin:Boolean;
      
      public var isPetelf:Boolean;
      
      public var isYinYang:Boolean;
      
      public var isYinYangSkillEffect:Boolean;
      
      public var buffs:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      public var isLhBoss:Boolean;
      
      public var isUnionWarBoss:Boolean;
      
      public var isAlwayRevive:Boolean;
      
      protected var _notUpdateHp:Boolean;
      
      public var isKeep1hpOnDead:Boolean;
      
      public var keepPercentHp:Number;
      
      public var isInhp1:Boolean;
      
      public var nowScreen:int;
      
      public var noTakeYyDog:Boolean;
      
      public function UserVOBase()
      {
         super();
      }
      
      public static function Reset_EID() : void
      {
         _EID = 10;
      }
      
      public static function getEID() : int
      {
         _EID = _EID + 1;
         return _EID;
      }
      
      public static function getTest() : UserVOBase
      {
         var _loc1_:UserVOBase = new UserVOBase();
         _loc1_.charId = 1001;
         _loc1_.userId = _loc1_.charId;
         _loc1_.hurtSkills = new Dictionary();
         _loc1_.hpLoseDict = [];
         _loc1_.hatred = new Dictionary();
         _loc1_.atk = 1;
         _loc1_.hp = 5000;
         _loc1_.hpMax = _loc1_.hp;
         _loc1_.phyDef = 20.4;
         _loc1_.magRes = 20.4;
         _loc1_.campId = 1;
         _loc1_.ps = 1;
         _loc1_.walkSpeed = 80;
         _loc1_.mp = 1000;
         _loc1_.mpMax = _loc1_.mp;
         _loc1_.name = "测试人";
         _loc1_.keyBoard.setDefault();
         return _loc1_;
      }
      
      public static function buildFormConfigVo(param1:RoleConfigVO) : UserVOBase
      {
         var _loc2_:UserVOBase = new UserVOBase();
         _loc2_.buildFromObject(param1.cloneToObject());
         _loc2_.charId = param1.id;
         _loc2_.configVo = param1;
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.walkSpeedOld = _loc2_.walkSpeed;
         return _loc2_;
      }
      
      public static function buildFormObject(param1:Object) : UserVOBase
      {
         var _loc2_:UserVOBase = new UserVOBase();
         _loc2_.buildFromObject(param1);
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.walkSpeedOld = _loc2_.walkSpeed;
         return _loc2_;
      }
      
      public function get campId() : int
      {
         return _campId;
      }
      
      public function set campId(param1:int) : void
      {
         _campId = param1;
      }
      
      public function get canAddHp() : Boolean
      {
         return _canAddHp;
      }
      
      public function set canAddHp(param1:Boolean) : void
      {
         _canAddHp = param1;
      }
      
      public function get childrens() : Vector.<UserVOBase>
      {
         return _childrens;
      }
      
      public function AddChildren(param1:UserVOBase) : void
      {
         param1.parent = this;
         _childrens.push(param1);
      }
      
      public function RemoveChildren(param1:UserVOBase) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < childrens.length)
         {
            if(childrens[_loc2_] == param1)
            {
               childrens.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      public function get takeSkills() : Dictionary
      {
         return _takeSkills;
      }
      
      public function get totalLoastHpPercent() : Number
      {
         return 0;
      }
      
      public function get buffProperty() : Object
      {
         return _buffProperty;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
      }
      
      public function getLevelTotalExp(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(param1 == -1)
         {
            param1 = this.level;
         }
         var _loc2_:int = 0;
         _loc4_ = 1;
         while(_loc4_ < param1 + 1)
         {
            _loc3_ = getLevelExp(_loc4_);
            _loc2_ += _loc3_;
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getLevelExp(param1:int) : int
      {
         return int((Math.pow(param1 - 1,3) + 60) / 5 * (Math.pow(param1 - 1,2) + 60));
      }
      
      public function getCurrentLevelExpPercent() : Number
      {
         var _loc3_:int = getLevelTotalExp(this.level - 1);
         var _loc1_:int = getLevelExp(this.level);
         return (exp - _loc3_) / _loc1_;
      }
      
      public function updateExp(param1:int) : void
      {
         this.exp += param1;
         if(this.exp >= getLevelTotalExp(this.level))
         {
            this.level++;
            updateLevel();
         }
      }
      
      public function updateLevel() : void
      {
         onUpdateLevel();
      }
      
      protected function onUpdateLevel() : void
      {
         this.hpMax = Math.pow(level - 1,2) + 50;
         this.hp = this.hpMax;
         this.atk = Math.pow(level,2) + 10;
         this.phyDef = this.level;
         this.reHP = this.level - 1;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(isDie)
         {
            return;
         }
         doInAdvanceTime(param1);
      }
      
      protected function doInAdvanceTime(param1:Number) : void
      {
         _nowTime += param1;
         if(_nowTime >= 1)
         {
            _nowTime -= 1;
            doIn1Second();
         }
      }
      
      protected function doIn1Second() : void
      {
         this.updateHP(this.reHP,false,"doIn1");
         this.updateMp(this.reMP,false,"doIn1");
      }
      
      public function updateHP(param1:Number, param2:Boolean, param3:String) : void
      {
         if(isDie || this.useHurtNum > 0)
         {
            return;
         }
         hp += param1;
         if(hp >= hpMax)
         {
            hp = hpMax;
         }
         else if(hp <= 0)
         {
            hp = 0;
            isDie = true;
         }
      }
      
      public function updateMp(param1:Number, param2:Boolean, param3:String) : void
      {
         var _loc4_:Boolean = true;
         this.mp += param1;
         if(mp >= mpMax)
         {
            mp = mpMax;
            _loc4_ = false;
         }
         else if(mp <= 0)
         {
            mp = 0;
            _loc4_ = false;
         }
      }
      
      public function SetHp(param1:Number) : void
      {
         hp = param1;
         if(hp <= 0)
         {
            hp = 0;
            isDie = true;
            if(this.isKeep1hpOnDead)
            {
               hp = 1;
               isDie = false;
               isInhp1 = true;
               this._notUpdateHp = true;
            }
         }
      }
      
      public function SetNotUpdateHp(param1:Boolean) : void
      {
         this._notUpdateHp = param1;
      }
      
      public function SetMp(param1:Number) : void
      {
         mp = param1;
      }
      
      public function getExp() : int
      {
         _exp = Math.pow(level - 1,2) + 60;
         return _exp;
      }
      
      public function onStart() : void
      {
         isDie = false;
         xp = 0;
         hp = hpMax;
         hitCombo = 0;
      }
      
      public function updateXP(param1:Number) : void
      {
         if(isUsingWuShuan)
         {
            return;
         }
         var _loc2_:Number = this.getBuffProperty("xpRatio");
         if(_loc2_ != 0)
         {
            param1 *= 1 + _loc2_;
         }
         xp += param1;
         if(xp < 0)
         {
            xp = 0;
         }
         else if(xp > xpMax)
         {
            xp = xpMax;
         }
      }
      
      public function getSaveObj() : Object
      {
         var _loc1_:Object = {};
         _loc1_.hpMax = this.hpMax;
         _loc1_.atk = this.atk;
         _loc1_.level = this.level;
         _loc1_.exp = this.exp;
         _loc1_.charID = this.charId;
         _loc1_.walkSpeed = this.walkSpeed;
         _loc1_.reHP = this.reHP;
         _loc1_.clearStage = this.clearStage;
         _loc1_.keyBoard = this.keyBoard.getObj();
         return _loc1_;
      }
      
      public function getHasHatred() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:Dictionary = hatred;
         for each(var _loc2_:int in _loc3_)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function getHatredEntity() : IEntity
      {
         var _loc4_:* = null;
         var _loc3_:Number = NaN;
         var _loc5_:Number = -1;
         var _loc6_:Number = -1;
         var _loc1_:Number = 99999;
         for(var _loc2_:String in this.hatred)
         {
            _loc3_ = Number(this.hatred[_loc2_].t);
            if(_loc3_ >= _loc6_)
            {
               _loc5_ = Number(_loc2_);
               _loc6_ = _loc3_;
            }
         }
         return this.hatred[_loc5_].e;
      }
      
      public function addHatred(param1:Number, param2:int, param3:IEntity) : void
      {
         if(this.hatred.hasOwnProperty(param1) == false)
         {
            this.hatred[param1] = {
               "t":param2,
               "e":param3
            };
         }
         else
         {
            this.hatred[param1].t += param2;
         }
      }
      
      public function removeHatredByEid(param1:Number) : void
      {
         delete this.hatred[param1];
      }
      
      public function removeAllHatred() : void
      {
      }
      
      public function getAllHatredArr() : Array
      {
         var _loc3_:int = -1;
         var _loc2_:Array = [];
         for(var _loc1_:String in this.hatred)
         {
            _loc3_ = int(_loc1_);
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function updateProtectScore(param1:int) : void
      {
         this.nowProScore += param1;
         if(this.protectPoint < 0)
         {
            this.nowProScore = this.protectPoint - 1;
         }
      }
      
      public function addAttributeByBuff(param1:BuffVO) : void
      {
         if(param1.addAttributeValue.length == 1)
         {
            var _loc2_:String = param1.attributeName;
            var _loc3_:Number = this[_loc2_] + Number(param1.addAttributeValue[0]);
            this[_loc2_] = _loc3_;
         }
      }
      
      public function removeAttributeByBuff(param1:BuffVO) : void
      {
         if(param1.addAttributeValue.length == 1)
         {
            var _loc2_:String = param1.attributeName;
            var _loc3_:Number = this[_loc2_] - Number(param1.addAttributeValue[0]);
            this[_loc2_] = _loc3_;
         }
      }
      
      public function getNextLevelExp() : Number
      {
         return 0;
      }
      
      public function updateReHP(param1:Number) : void
      {
         reHP += param1;
      }
      
      public function updatePropertyByBuff(param1:Number, param2:String) : void
      {
         if(!_buffProperty.hasOwnProperty(param2))
         {
            _buffProperty[param2] = 0;
         }
         var _loc3_:String = param2;
         var _loc4_:Number = _buffProperty[_loc3_] + param1;
         _buffProperty[_loc3_] = _loc4_;
      }
      
      public function getBuffProperty(param1:String) : Number
      {
         if(!_buffProperty.hasOwnProperty(param1))
         {
            _buffProperty[param1] = 0;
         }
         return _buffProperty[param1];
      }
      
      public function removeBuffProperty() : void
      {
         for(var _loc1_:String in _buffProperty)
         {
            delete _buffProperty[_loc1_];
         }
      }
      
      public function Init() : void
      {
         isDie = false;
         isUsingWuShuan = false;
         dead = false;
         this.hitCombo = 0;
         this.hitComboMax = 0;
         this.xp = 0;
         this._prevWingCurrCd = -1;
         this.isInhp1 = false;
         this._notUpdateHp = false;
         if(getWingSkill())
         {
            this._prevWingCurrCd = getWingSkill().currCd;
            getWingSkill().currCd = getWingSkill().cd;
            getWingSkill().cdPer = 0;
         }
         SetHp(hpMax);
         SetMp(mpMax);
         TransformingBack();
      }
      
      public function buildFromUVO(param1:UserVOBase) : void
      {
         this.charId = param1.charId;
         this.campId = param1.campId;
         this.critical = param1.allcritical;
         this.atk = param1.allatk;
         this.hit = param1.allhit;
         this.phyDef = param1.allphyDef;
         this.lucky = param1.alllucky;
         this.name = param1.name;
         this.parent = param1;
         this.level = param1.level;
         this.hp = param1.hp;
         this.mp = param1.mp;
         this.mpMax = param1.mpMax;
         this.keyBoard.setKey(89,"skill1");
         this.keyBoard.setKey(85,"skill2");
         this.keyBoard.setKey(73,"skill3");
         this.keyBoard.setKey(79,"skill4");
         this.keyBoard.setKey(76,"skill5");
         this.keyBoard.setKey(80,"aoyiSkill");
         this.keyBoard.setKey(90,"HORSE");
         this.keyBoard.setKey(81,"CHANGE_PROFESSION");
         this.keyBoard.setKey(32,ActionState.WU_SHUAN);
         this.keyBoard.setKey(82,"WingSkill");
      }
      
      public function buildFromUVOResist(param1:*) : void
      {
      }
      
      public function getTakeSkillByAc(param1:String) : TakeSkillParam
      {
         return takeSkills[param1];
      }
      
      public function getTakeSkillByItemId(param1:Number) : TakeSkillParam
      {
         for each(var _loc2_:TakeSkillParam in this.takeSkills)
         {
            if(_loc2_.itemId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get allhpMax() : Number
      {
         return this.hpMax;
      }
      
      public function get allreHP() : Number
      {
         return this.reHP;
      }
      
      public function get allreMP() : Number
      {
         return this.reMP;
      }
      
      public function get allcritical() : Number
      {
         return this.critical;
      }
      
      public function get alldodge() : Number
      {
         return this.dodge;
      }
      
      public function get allmpMax() : Number
      {
         return this.mpMax;
      }
      
      public function get allatk() : Number
      {
         return this.atk;
      }
      
      public function get allphyDef() : Number
      {
         return this.phyDef;
      }
      
      public function get allhit() : Number
      {
         return this.hit;
      }
      
      public function get allguardian() : Number
      {
         return this.guardian;
      }
      
      public function get alltoughness() : Number
      {
         return this.toughness;
      }
      
      public function get alllucky() : Number
      {
         return this.lucky;
      }
      
      public function get isTransforming() : Boolean
      {
         return false;
      }
      
      public function TransformingBack() : void
      {
      }
      
      public function getCanAddHp() : Boolean
      {
         return _canAddHp;
      }
      
      public function getSkillConfigByID(param1:int) : SkillConfigVO
      {
         return null;
      }
      
      public function syncParentCDMP() : void
      {
         var _loc1_:SkillConfigVO = null;
         var _loc2_:SkillConfigVO = null;
         this.mp = parent.mp;
         for each(var _loc4_:TakeSkillParam in this.takeSkills)
         {
            if(_loc4_.isSkill())
            {
               _loc2_ = this.getSkillConfigByID(_loc4_.skid);
            }
            for each(var _loc3_:TakeSkillParam in parent.takeSkills)
            {
               if(_loc4_.isSkill() && _loc3_.isSkill() && _loc4_.acname == _loc3_.acname)
               {
                  _loc1_ = parent.getSkillConfigByID(_loc3_.skid);
                  if(_loc2_ && _loc1_)
                  {
                     _loc2_.curCd = _loc1_.curCd;
                  }
               }
            }
         }
      }
      
      public function CloneUvoProperty(param1:UserVOBase) : void
      {
         this.hp = param1.hpMax;
         this.hpMax = param1.hpMax;
         this.mp = param1.mpMax;
         this.mpMax = param1.mpMax;
         this.atk = param1.allatk;
         this.phyDef = param1.phyDef;
         this.level = param1.level;
         this.critical = param1.allcritical;
         this.lucky = param1.lucky;
         this.dodge = param1.alldodge;
         this.toughness = param1.toughness;
         this.guardian = param1.guardian;
         this.hit = param1.hit;
      }
      
      public function CloneUvoAllProperty(param1:UserVOBase, param2:Number = 1) : void
      {
         this.hp = param1.allhpMax * param2;
         this.hpMax = param1.allhpMax * param2;
         this.mp = param1.allmpMax * param2;
         this.mpMax = param1.allmpMax * param2;
         this.atk = param1.allatk * param2;
         this.phyDef = param1.allphyDef * param2;
         this.level = param1.level * param2;
         this.critical = param1.allcritical * param2;
         this.lucky = param1.alllucky * param2;
         this.dodge = param1.alldodge * param2;
         this.toughness = param1.alltoughness * param2;
         this.guardian = param1.allguardian * param2;
         this.reHP = param1.allreHP * param2;
         this.reMP = param1.allreMP * param2;
         this.hit = param1.allhit * param2;
         this.lightResist = param1.lightResist * param2;
         this.darkResist = param1.darkResist * param2;
         this.waterResist = param1.waterResist * param2;
         this.fireResist = param1.fireResist * param2;
         this.woodResist = param1.woodResist * param2;
         this.soilResist = param1.soilResist * param2;
         this.windResist = param1.windResist * param2;
         this.rayResist = param1.rayResist * param2;
      }
      
      public function getHpValue(param1:Number) : Number
      {
         return param1;
      }
      
      public function ReSet() : void
      {
      }
      
      public function clearMaigcTrigger() : void
      {
      }
      
      public function getReviveRatio() : Number
      {
         return 0;
      }
      
      public function getWingSkill() : Object
      {
         return null;
      }
      
      public function updateWingSkill() : void
      {
      }
      
      public function removeWingSkill() : void
      {
      }
      
      public function backWingCurrCd() : void
      {
         if(getWingSkill() && this._prevWingCurrCd > -1)
         {
            getWingSkill().currCd = this._prevWingCurrCd;
            getWingSkill().cdPer = getWingSkill().currCd / getWingSkill().cd;
         }
      }
      
      public function getSecretSkillBySkillId(param1:int) : Array
      {
         return null;
      }
      
      public function reSetNowTime() : void
      {
         _nowTime = 0;
      }
      
      public function getIsYinYang() : Boolean
      {
         return charId == 2027 || charId == 2097 || charId == 1700711 || charId == 1700712;
      }
      
      public function getHideBossBleedBar() : Boolean
      {
         if(this.isAlwayRevive)
         {
            return false;
         }
         return this.hp <= 0;
      }
   }
}

