package models.vo
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.utils.Dictionary;
   import models.configs.CommonConfig;
   import models.configs.PetHetiAttributeConfigVO;
   import models.proxys.PetHetiAttributeProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PowerAttributeVo;
   import models.vo.pet.PetCharacterVo;
   import models.vo.pet.PetElfVo;
   import models.vo.pet.PetFacadeVo;
   
   public class PetUserVO extends UserVO
   {
      
      public static const petTowerXPMaxRatio:Number = 0.9;
      
      public var catchDifficulty:int;
      
      public var babyDifficulty:int;
      
      public var grow:int;
      
      public var sort:int;
      
      public var evolveLevel:int;
      
      public var evolveProp:int;
      
      public var devPetId:int;
      
      public var capacity:String;
      
      public var bone:Number;
      
      public var wakan:String;
      
      public var capacityMax:int;
      
      public var boneMax:int;
      
      public var wakanMax:int;
      
      public var skillProbability:String;
      
      public var levelUpSkillProbability:Number;
      
      public var hpQualification:int;
      
      public var reHpQualification:int;
      
      public var atkQualification:int;
      
      public var defQualification:int;
      
      public var skillId:String;
      
      public var devSkillId:String;
      
      public var petHeadIcon:String;
      
      public var hpQuaMax:int;
      
      public var reHpQuaMax:int;
      
      public var atkQuaMax:int;
      
      public var defQuaMax:int;
      
      public var xMove:Number;
      
      public var aoyiTrainMax:int;
      
      public var aoyiItemId:int;
      
      public var part:String;
      
      public var skills:String;
      
      private var _horseUserVo:PetUserVO;
      
      private var _petUserVo:PetUserVO;
      
      public var fightStatus:int = -1;
      
      public var switchAble:Boolean;
      
      public var physical:Number;
      
      private var _setPassivitySkill:Object;
      
      public var character:int;
      
      public var facadeId:Number;
      
      public var showFace:int = 1;
      
      public var petBadge:Object;
      
      public var isInHeti:Boolean;
      
      public var _isHeTi:Boolean;
      
      public var buffTagetType:String;
      
      public function PetUserVO()
      {
         super();
      }
      
      public static function buildFormConfigVo(param1:PetConfigVO) : PetUserVO
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc2_:PetUserVO = new PetUserVO();
         _loc2_.buildFromObject(param1.cloneToObject());
         _loc2_.charId = param1.id;
         _loc2_.configVo = param1;
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.mp = _loc2_.mpMax;
         for each(var _loc4_:SkillConfigVO in _loc2_.configVo.skills)
         {
            _loc4_.level = 1;
         }
         _loc5_ = 0;
         while(_loc5_ < ActionState.ATTACK_NAMES.length)
         {
            _loc3_ = ActionState.ATTACK_NAMES[_loc5_];
            if(param1.hasOwnProperty(_loc3_))
            {
               _loc2_.setTakeSkill(param1[_loc3_],-1,_loc3_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      override public function Init() : void
      {
         super.Init();
         if(this.takeSkills["aoyiSkill"])
         {
            if(this.isPetPk)
            {
               this.xp = this.xpMax * 1;
            }
            else if(this.isPetBrawl)
            {
               this.xp = this.xpMax * CommonConfig.petBattleAoyiPowerIndex;
            }
            else
            {
               this.xp = this.xpMax * 0.5;
            }
            if(this.isPetTower)
            {
               this.xp = this.xpMax * 0.9;
            }
         }
         this.isInHeti = false;
      }
      
      public function get petUserVo() : PetUserVO
      {
         return _petUserVo;
      }
      
      public function set petUserVo(param1:PetUserVO) : void
      {
         _petUserVo = param1;
      }
      
      public function get horseUserVo() : PetUserVO
      {
         return _horseUserVo;
      }
      
      public function set horseUserVo(param1:PetUserVO) : void
      {
         _horseUserVo = param1;
      }
      
      public function setPassivitySkill(param1:Object) : void
      {
         _setPassivitySkill = param1;
      }
      
      override public function updateExp(param1:int) : void
      {
         super.updateExp(param1);
      }
      
      public function updateExp2(param1:int, param2:int) : void
      {
         if(param1 + this.exp >= this.getNextLevelExp())
         {
            if(this.level == param2)
            {
               this.exp = this.getNextLevelExp();
               return;
            }
         }
         super.updateExp(param1);
      }
      
      override public function updateXP(param1:Number) : void
      {
         if(!this.takeSkills["aoyiSkill"])
         {
            return;
         }
         super.updateXP(param1);
      }
      
      override protected function onUpdateLevel() : void
      {
      }
      
      override public function updateProperty() : void
      {
         if(configVo.reduceEndurance > 0)
         {
            this.reduceEndurance = 1600 / (configVo.reduceEndurance + this.physical * 4);
            if(this.isHeti())
            {
               this.reduceEndurance = 88 - this.physical * 5;
            }
         }
         if(configVo.reEndurance > 0)
         {
            this.reEndurance = 10 + this.physical;
         }
      }
      
      override protected function onAddLev(param1:int, param2:Number) : void
      {
         super.onAddLev(param1,param2);
         if(param1 >= CommonConfig.levelMax)
         {
            param1 = CommonConfig.levelMax;
            this.exp = param2;
         }
      }
      
      public function onChangeCharId() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         _loc2_ = 0;
         while(_loc2_ < ActionState.ATTACK_NAMES.length)
         {
            _loc1_ = ActionState.ATTACK_NAMES[_loc2_];
            if(configVo.hasOwnProperty(_loc1_))
            {
               this.setTakeSkill(configVo[_loc1_],-1,_loc1_);
            }
            _loc2_++;
         }
      }
      
      public function get fightPowers() : Number
      {
         var _loc2_:PowerAttributeVo = ItemVoManager.getIns().getConfigVoById(2,"PowerAttribute") as PowerAttributeVo;
         var _loc1_:Number = allhpMax * _loc2_.petHpMax + allmpMax * _loc2_.mpMax + allatk * _loc2_.atk + allphyDef * _loc2_.phyDef + allhit * _loc2_.hit + alldodge * _loc2_.dodge;
         return _loc1_ + (allcritical * _loc2_.critical + alltoughness * _loc2_.toughness + alllucky * _loc2_.lucky + allguardian * _loc2_.guardian + allreHP * _loc2_.reHP + allreMP * _loc2_.reMP);
      }
      
      public function copyPropertyFrom(param1:PetUserVO, param2:Boolean) : void
      {
         var _loc4_:PetHetiAttributeConfigVO = null;
         var _loc3_:PetHetiAttributeConfigVO = null;
         var _loc7_:Object = null;
         var _loc6_:UserVO = null;
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:Boolean = param1.isHeti();
         SimpleTextLog.getIns().log2("copyPropertyFrom isheti=" + _loc10_);
         if(_loc10_)
         {
            _loc4_ = PetHetiAttributeProxy.getConfigById(1);
            _loc3_ = PetHetiAttributeProxy.getConfigById(2);
            _loc7_ = PetHetiAttributeProxy.getObjectById(1);
            _loc6_ = param1.playerUserVo;
            if(!_loc6_)
            {
               return;
            }
            if(this.horseUserVo)
            {
               for(var _loc5_:String in _loc7_)
               {
                  if(_loc5_ != "id")
                  {
                     this[_loc5_] = this.beforeHetiAttr[_loc5_];
                     SimpleTextLog.getIns().log2("我是宠物  name=" + _loc5_,this[_loc5_]);
                  }
               }
               _loc9_ = param1.hp * _loc6_.beforeHetiAttr.hp / (_loc6_.beforeHetiAttr.hp + this.beforeHetiAttr.hp) / _loc4_.hp;
               _loc8_ = param1.hp * this.beforeHetiAttr.hp / (_loc6_.beforeHetiAttr.hp + this.beforeHetiAttr.hp) / _loc3_.hp;
               _loc6_.SetHp(_loc9_);
               this.SetHp(_loc8_);
               SimpleTextLog.getIns().log2("人物  rolehp=" + _loc9_);
               SimpleTextLog.getIns().log2("宠物  pethp=" + _loc8_);
               this.isInHeti = false;
               this.horseUserVo.isInHeti = false;
            }
            else
            {
               param1.beforeHetiAttr = {};
               _loc6_.beforeHetiAttr = {};
               for(_loc5_ in _loc7_)
               {
                  if(_loc5_ != "id")
                  {
                     param1.beforeHetiAttr[_loc5_] = param1[_loc5_];
                     _loc6_.beforeHetiAttr[_loc5_] = _loc6_[_loc5_];
                     this[_loc5_] = _loc4_[_loc5_] * _loc6_[_loc5_] + _loc3_[_loc5_] * param1[_loc5_];
                     SimpleTextLog.getIns().log2("我是坐骑  name=" + _loc5_,this[_loc5_]);
                  }
               }
               if(param2)
               {
                  this.isInHeti = true;
               }
               this.exp = param1.exp;
            }
         }
         else
         {
            this.hp = param1.hp;
            this.mp = param1.mp;
            this.exp = param1.exp;
         }
         this.isDie = param1.isDie;
      }
      
      public function onLevelUpAtBattle() : void
      {
         if(this.type == "horse")
         {
            if(this.petUserVo)
            {
               this.copyPropertyFrom(this.petUserVo,false);
            }
         }
      }
      
      override public function get allatk() : Number
      {
         var _loc1_:Number = this.atk + getBuffProperty("atk");
         return _loc1_ + _loc1_ * getCharacterAdd("atk");
      }
      
      override public function get allphyDef() : Number
      {
         var _loc1_:Number = this.phyDef + getBuffProperty("phyDef");
         return _loc1_ + _loc1_ * getCharacterAdd("phyDef");
      }
      
      override public function get alldodge() : Number
      {
         var _loc1_:Number = this.dodge + getBuffProperty("dodge");
         return _loc1_ + _loc1_ * getCharacterAdd("dodge");
      }
      
      override public function get allcritical() : Number
      {
         var _loc1_:Number = this.critical + getBuffProperty("critical");
         return _loc1_ + _loc1_ * getCharacterAdd("critical");
      }
      
      private function getCharacterAdd(param1:String) : Number
      {
         if(SimpleTextLog.Close)
         {
         }
         var _loc2_:PetCharacterVo = ItemVoManager.getIns().getConfigVoById(character,"PetCharacter") as PetCharacterVo;
         return Number(_loc2_[param1]);
      }
      
      public function getResourceUrls() : Array
      {
         var _loc1_:Array = [[],[],[],[]];
         var _loc2_:ResourceVO = this.getResourceVo();
         _loc1_[3].push(_loc2_.getManNormalURL());
         _loc1_[0].push(_loc2_.getManNormalURL());
         if(_loc2_.battle)
         {
            _loc1_[3].push(_loc2_.getManBattleURL());
            _loc1_[1].push(_loc2_.getManBattleURL());
         }
         if(_loc2_.battle2 != null)
         {
            _loc1_[3].push(_loc2_.getManBattle2URLs());
            _loc1_[1].push(_loc2_.getManBattle2URLs());
         }
         var _loc3_:String = _loc2_.sound;
         if(_loc3_ && _loc3_ != "")
         {
            _loc3_ = _loc2_.getSoundUrl();
            _loc1_[3].push(_loc3_);
            _loc1_[2].push(_loc3_);
         }
         return _loc1_;
      }
      
      public function getResourceVo() : ResourceVO
      {
         var _loc2_:PetFacadeVo = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Number = this.facadeId;
         if(this.showFace != 1)
         {
            _loc1_ = 0;
         }
         if(_loc1_ > 0)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"PetFacade") as PetFacadeVo;
            _loc3_ = _loc2_.petResourceId;
            if(this.sex == 2)
            {
               _loc3_ = _loc2_.petResource_female;
            }
            if(this.horseUserVo)
            {
               _loc3_ = _loc2_.petResourceId;
               if(this.sex == 2)
               {
                  _loc3_ = _loc2_.petResource_female;
               }
            }
            else if(this.petUserVo || this._isHeTi)
            {
               _loc3_ = _loc2_.horseResourceId;
               if(this.sex == 2)
               {
                  _loc3_ = _loc2_.horseResource_female;
               }
            }
         }
         else
         {
            _loc5_ = this.charId;
            _loc3_ = this.configVo.resourceId;
            if(this.sex == 2)
            {
               _loc3_ = int(PetConfigVO(this.configVo).resource_female);
            }
         }
         return ResourceManager.getIns().getResourceByID(_loc3_);
      }
      
      public function getFacadeVo() : PetFacadeVo
      {
         var _loc2_:* = null;
         var _loc1_:Number = this.facadeId;
         if(this.showFace != 1)
         {
            _loc1_ = 0;
         }
         if(_loc1_ > 0)
         {
            return ItemVoManager.getIns().getConfigVoById(_loc1_,"PetFacade") as PetFacadeVo;
         }
         return null;
      }
      
      override public function getSkillConfigByID(param1:int) : SkillConfigVO
      {
         var _loc7_:PetFacadeVo = null;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc8_:SkillConfigVO = super.getSkillConfigByID(param1);
         if(_loc8_)
         {
            _loc7_ = this.getFacadeVo();
            if(_loc7_)
            {
               _loc2_ = [];
               if(this.horseUserVo)
               {
                  if(!_loc7_.petSkillChange)
                  {
                     _loc7_.petSkillChange = "";
                  }
                  _loc2_ = _loc7_.petSkillChange.split(";");
               }
               else if(this.petUserVo)
               {
                  if(!_loc7_.petHorseSkillChange)
                  {
                     _loc7_.petHorseSkillChange = "";
                  }
                  _loc2_ = _loc7_.petHorseSkillChange.split(";");
               }
               else
               {
                  if(!_loc7_.petSkillChange)
                  {
                     _loc7_.petSkillChange = "";
                  }
                  _loc2_ = _loc7_.petSkillChange.split(";");
               }
               _loc5_ = [];
               _loc9_ = 0;
               while(_loc9_ < _loc2_.length)
               {
                  _loc4_ = _loc2_[_loc9_].split("-");
                  _loc6_ = Number(_loc4_[0]);
                  _loc3_ = Number(_loc4_[1]);
                  if(_loc6_ == param1)
                  {
                     if(!this.configVo.skills[_loc3_])
                     {
                        this.configVo.skills[_loc3_] = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
                     }
                     if(this.configVo.skills[_loc3_])
                     {
                        this.configVo.skills[_loc3_].level = _loc8_.level;
                        _loc8_ = this.configVo.skills[_loc3_];
                     }
                     break;
                  }
                  _loc9_++;
               }
            }
         }
         return _loc8_;
      }
      
      public function getPetelfUrl() : String
      {
         var _loc1_:PetElfVo = ItemVoManager.getIns().getConfigVoById(this.equipments.petElf.id,"PetElf") as PetElfVo;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc1_.resourceId);
         return _loc2_.getManNormalURL();
      }
      
      public function isHeti() : Boolean
      {
         return PetConfigVO(this.configVo).hetiId > 0 || _isHeTi;
      }
   }
}

