package prefabs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetElfVo;
   import nape.phys.Material;
   import prefabs.scripts.PetelfEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.petelf.P240010101;
   import viewers.entitys.petelf.P240040101;
   import viewers.entitys.petelf.P240120101;
   
   public class Petelf extends PrefabBasic
   {
      
      private var parChar:CharEntity;
      
      private var petelfVo:PetElfVo;
      
      private var petCfg:ManConfigVO;
      
      public function Petelf(param1:CharEntity, param2:int, param3:int, param4:int)
      {
         this.parChar = param1;
         this.petelfVo = ItemVoManager.getIns().getConfigVoById(UserVO(this.parChar.userVo).equipments.petElf.id,"PetElf") as PetElfVo;
         var _loc7_:ObjectVO = new ObjectVO();
         var _loc5_:Dictionary = new Dictionary();
         _loc7_.properties = _loc5_;
         petCfg = param1.manConfig;
         if(!petCfg.petElfOffset)
         {
            petCfg.petElfOffset = [-80,-90];
         }
         var _loc6_:int = param1.GetDirection().x;
         _loc7_.x = param2 + _loc6_ * int(petCfg.petElfOffset[0]);
         _loc7_.y = param3 + int(petCfg.petElfOffset[1]);
         _loc7_.width = _loc7_.height = 48;
         _loc7_.name = "petelf_" + param1.userVo.entityId;
         _loc7_.type = "ObjectVo";
         _loc7_.createAtInit = true;
         _loc7_.rotation = 0;
         _loc5_.active = true;
         _loc5_.body = true;
         _loc5_.bodyType = "kc";
         _loc5_.direction = 1;
         _loc5_.tag = "petelf";
         _loc5_["zSort"] = 18001;
         _loc5_["collisionGroup"] = 32768;
         _loc5_["sensorGroup"] = 32768;
         _loc5_["allowRotation"] = false;
         _loc5_["campId"] = param4;
         _loc5_["shapeType"] = "Circle";
         _loc7_.properties = _loc5_;
         super(_loc7_);
      }
      
      override protected function getAssetUrl() : String
      {
         if(!_resvo)
         {
            _resvo = ResourceManager.getIns().getResourceByID(this.petelfVo.resourceId);
         }
         return _resvo.getManNormalURL();
      }
      
      override protected function onReady(param1:ManResourceVO) : void
      {
         this.onReady1(param1);
      }
      
      override protected function onReady1(param1:ManResourceVO) : void
      {
         start();
      }
      
      override protected function onloadAssetComplete2(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:int = 11;
         if(_resvo && _resvo.resourceType == 12)
         {
            _loc2_ = 12;
         }
         else if(_resvo && _resvo.resourceType == 120)
         {
            _loc2_ = 120;
         }
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady3);
      }
      
      protected function onReady3(param1:ManResourceVO) : void
      {
         start();
      }
      
      override protected function beforeInit() : void
      {
         super.beforeInit();
         this.objectVo.properties["dres"] = getAssetUrl();
      }
      
      override protected function inInit() : void
      {
         var _loc15_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc10_:String = null;
         _loc7_ = 0;
         var _loc3_:String = null;
         var _loc1_:SkillConfigVO = null;
         super.inInit();
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.collisionMask = 0;
         var _loc2_:ManResourceVO = manres;
         var _loc8_:ManResourceVO;
         _loc2_ = _loc8_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManNormalURL());
         var _loc14_:Class = PetelfEntity;
         manConfig = new RoleConfigVO();
         manConfig.id = this.petelfVo.id;
         manConfig.resourceId = this.petelfVo.resourceId;
         manConfig.name = this.petelfVo.name;
         manConfig.walkSpeed = this.petelfVo.walkSpeed;
         manConfig.classType = this.petelfVo.classType;
         manConfig.moveType = 2;
         var _loc9_:String = this.petelfVo.skills || "";
         var _loc5_:Boolean = this.petelfVo.wearELfType > 0 && this.petelfVo.wearELfType == this.petCfg.wearELfType;
         if(_loc5_)
         {
            _loc9_ = this.petelfVo.specialSkills;
         }
         if(!_loc9_)
         {
            _loc9_ = "";
         }
         var _loc11_:Array = _loc9_.split(";");
         _loc7_ = 0;
         while(_loc7_ < _loc11_.length)
         {
            _loc15_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc11_[_loc7_]);
            if(_loc15_)
            {
               manConfig.buildSkills(_loc15_.clone(),ActionState["SKILL" + (_loc7_ + 1)]);
            }
            _loc7_++;
         }
         if(this.petelfVo.appearSkill)
         {
            _loc15_ = SkillModelManager.getIns().getSkillConfigVOByID(int(this.petelfVo.appearSkill));
            manConfig.buildSkills(_loc15_.clone(),"appear");
            manConfig.appearSkill = int(this.petelfVo.appearSkill);
         }
         if(_loc5_ && !!this.petelfVo.specialAppearSkill)
         {
            manConfig.appearSkill = int(this.petelfVo.specialAppearSkill);
            if(!manConfig.skills["appear"])
            {
               _loc15_ = SkillModelManager.getIns().getSkillConfigVOByID(manConfig.appearSkill);
               manConfig.buildSkills(_loc15_.clone(),"appear");
            }
         }
         if(_loc11_.length > 0)
         {
            manConfig.skill1 = int(_loc11_.shift());
         }
         if(_loc11_.length > 0)
         {
            manConfig.skill2 = int(_loc11_.shift());
         }
         if(_loc11_.length > 0)
         {
            manConfig.skill3 = int(_loc11_.shift());
         }
         if(_loc11_.length > 0)
         {
            manConfig.skill4 = int(_loc11_.shift());
         }
         if(manConfig.classType > 0)
         {
            _loc10_ = "viewers.entitys.petelf.P" + manConfig.classType;
            _loc14_ = getDefinitionByName(_loc10_) as Class;
         }
         var _loc4_:PetelfEntity = new _loc14_(false,manConfig,_loc2_,false,false,this.gameObject.campId);
         var _loc12_:UserVO = new UserVO();
         _loc12_.configVo = manConfig;
         _loc12_.Init();
         _loc12_.clearTakeSkill();
         _loc12_.walkSpeed = manConfig.walkSpeed;
         _loc12_.campId = this.parChar.userVo.campId;
         _loc12_.CloneUvoAllProperty(this.parChar.userVo);
         _loc12_.isPetelf = true;
         _loc4_.userVo = _loc12_;
         _loc4_.SetFollowOffset(petCfg.petElfOffset);
         for each(var _loc13_:SkillConfigVO in _loc12_.configVo.skills)
         {
            if(_loc13_.level == 0)
            {
               _loc13_.level = 1;
            }
         }
         _loc7_ = 0;
         while(_loc7_ < ActionState.ATTACK_NAMES.length)
         {
            _loc3_ = ActionState.ATTACK_NAMES[_loc7_];
            if(_loc12_.configVo.hasOwnProperty(_loc3_))
            {
               _loc12_.setTakeSkill(_loc12_.configVo[_loc3_],-1,_loc3_);
            }
            _loc7_++;
         }
         _loc12_.setTakeSkill(_loc12_.configVo["skill1"],-1,"skill1");
         _loc12_.setTakeSkill(_loc12_.configVo["skill2"],-1,"skill2");
         _loc12_.setTakeSkill(_loc12_.configVo["skill3"],-1,"skill3");
         _loc12_.setTakeSkill(_loc12_.configVo["skill4"],-1,"skill4");
         _loc12_.setTakeSkill(_loc12_.configVo["skill5"],-1,"skill5");
         _loc12_.setTakeSkill(_loc12_.configVo["appearSkill"],-1,"appear");
         _loc12_.setTakeSkill(_loc12_.configVo["dieSkill"],-1,"dead");
         _loc12_.setTakeSkill(_loc12_.configVo["protectSkill"],-1,"protect");
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(manConfig.moveType == 1)
         {
            _loc4_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc4_);
         gameObject.parentGameObject = this.parChar.gameObject;
         for(var _loc6_:String in manConfig.skills)
         {
            if(!(_loc6_ == "appear" || _loc6_ == "protect"))
            {
               _loc1_ = manConfig.skills[_loc6_];
               if(!_loc1_.atkRange)
               {
                  throw new NullError("sk.atkRange=null" + _loc1_.name + _loc1_.id + _loc4_.userVo.configVo.name);
               }
               gameObject.addComponent(new AttackRecViewControl(_loc6_,_loc1_.atkRange,BattleMapBase.ShowViewRectangle));
            }
         }
         P240010101;
         P240040101;
         P240120101;
      }
   }
}

