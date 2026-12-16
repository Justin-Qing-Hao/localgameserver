package prefabs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import nape.phys.Material;
   import prefabs.scripts.MagicWeaponEntity;
   import viewers.entitys.enemys.E20806;
   import viewers.entitys.enemys.E9003;
   import viewers.entitys.weapons.FuYaoSuo;
   import viewers.entitys.weapons.QingLongSword;
   import viewers.entitys.weapons.Shenxingbaozhu;
   import viewers.entitys.weapons.Tg;
   
   public class MagicWeapon extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var parentGameObject:GameObject;
      
      private var itemvo:ItemVo;
      
      private var uid:Number;
      
      private var ps:int;
      
      private var parentUserVo:UserVO;
      
      private var levP:LevelParam;
      
      public function MagicWeapon(param1:ItemVo, param2:UserVO, param3:GameObject, param4:int, param5:int, param6:int, param7:LevelParam = null)
      {
         this.levP = param7;
         this.parentUserVo = param2;
         this.ps = param2.ps;
         this.uid = param2.userId;
         this.itemvo = param1;
         this.parentGameObject = param3;
         var _loc9_:ObjectVO = new ObjectVO();
         var _loc8_:Dictionary = new Dictionary();
         _loc9_.properties = _loc8_;
         _loc9_.x = param4;
         _loc9_.y = param5;
         _loc9_.width = _loc9_.height = 48;
         _loc9_.name = "MagicWeapon_" + param2.userId + "_" + this.ps;
         _loc9_.type = "ObjectVo";
         _loc9_.createAtInit = true;
         _loc9_.rotation = 0;
         _loc8_.active = true;
         _loc8_.body = true;
         _loc8_.bodyType = "kc";
         _loc8_.direction = 1;
         _loc8_.tag = "magicWeapon";
         _loc8_["zSort"] = 18000;
         _loc8_["collisionGroup"] = 32768;
         _loc8_["sensorGroup"] = 32768;
         _loc8_["allowRotation"] = false;
         _loc8_["campId"] = param6;
         _loc8_["shapeType"] = "Circle";
         _loc9_.properties = _loc8_;
         super(_loc9_);
      }
      
      override protected function getAssetUrl() : String
      {
         if(!_resvo)
         {
            _resvo = ModelManager.getMagicWeaponResVo(itemvo.id);
         }
         return _resvo.getManNormalURL();
      }
      
      override protected function start() : void
      {
         super.start();
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:MagicweaponVo = null;
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         super.beforeInit();
         if(!manConfig)
         {
            manConfig = new RoleConfigVO();
            manConfig.id = itemvo.id;
            manConfig.resourceId = itemvo.resourceId;
            manConfig.moveType = 2;
            manConfig.classType = 0;
            _loc1_ = ModelManager.getMagicWeaponConfigVO(itemvo.id);
            manConfig.skill1 = _loc1_.effect1;
            manConfig.skill2 = _loc1_.effect2;
            manConfig.skill3 = _loc1_.effect3;
            manConfig.skill4 = _loc1_.effect4;
            manConfig.skill5 = _loc1_.effect5;
            _loc3_ = 1;
            while(_loc3_ <= 5)
            {
               _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(manConfig["skill" + _loc3_],true);
               if(_loc2_)
               {
                  _loc2_.level = itemvo.level;
                  if(_loc2_.level < 0)
                  {
                     _loc2_.level = 1;
                  }
                  manConfig.buildSkills(_loc2_,ActionState["SKILL" + _loc3_]);
               }
               _loc3_++;
            }
         }
         if(!_resvo)
         {
            _resvo = ModelManager.getMagicWeaponResVo(itemvo.id);
         }
         if(_resvo.resourceType == 31)
         {
            this.objectVo.properties["dres"] = getAssetUrl();
         }
         else if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            this.objectVo.properties["dres"] = getAssetUrl();
         }
         else
         {
            this.objectVo.properties["bres"] = getAssetUrl();
         }
      }
      
      override protected function inInit() : void
      {
         var _loc2_:ManResourceVO = null;
         var _loc3_:String = null;
         super.inInit();
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.collisionMask = 0;
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc2_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
            _loc1_ = _loc2_;
         }
         else if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            _loc1_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
         }
         var _loc5_:Class = MagicWeaponEntity;
         if(manConfig.classType > 0)
         {
            E20806;
            E9003;
            _loc3_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc5_ = getDefinitionByName(_loc3_) as Class;
         }
         if(itemvo.id == 130060001 || itemvo.id == 130060002 || itemvo.id == 130060003 || itemvo.id == 130060004 || itemvo.id == 130060005 || itemvo.id == 130060006 || itemvo.id == 130060007)
         {
            _loc5_ = Shenxingbaozhu;
         }
         if(itemvo.id == 130120001 || itemvo.id == 130120002 || itemvo.id == 130120003 || itemvo.id == 130120004 || itemvo.id == 130120005 || itemvo.id == 130120006 || itemvo.id == 130120007 || itemvo.id == 130120008 || itemvo.id == 130120009)
         {
            _loc5_ = QingLongSword;
         }
         if(itemvo.id == 130170001 || itemvo.id == 130170002 || itemvo.id == 130170003 || itemvo.id == 130170004 || itemvo.id == 130170005)
         {
            _loc5_ = Tg;
         }
         else if(itemvo.id == 130190001 || itemvo.id == 130190002 || itemvo.id == 130190003 || itemvo.id == 130190004 || itemvo.id == 130190005)
         {
            _loc5_ = FuYaoSuo;
         }
         var _loc4_:MagicWeaponEntity = new _loc5_(true,manConfig,_loc1_,false,false,this.gameObject.campId,itemvo,this.levP);
         uservo = UserVO.buildFormConfigVo(manConfig);
         uservo.level = this.parentUserVo.level;
         _loc4_.userVo = uservo;
         uservo.userId = uid;
         uservo.ps = this.ps;
         uservo.charId = manConfig.id;
         uservo.atk = this.parentUserVo.atk;
         uservo.critical = this.parentUserVo.critical;
         uservo.hit = this.parentUserVo.hit;
         uservo.lucky = this.parentUserVo.lucky;
         uservo.isMe = parentUserVo.isMe;
         uservo.isTeam = parentUserVo.isTeam;
         _loc4_.userVo.type = "monster";
         _loc4_.userVo.campId = this.gameObject.campId;
         uservo.calHitcomboxAddUserVo = this.parentUserVo;
         uservo.isMagic = true;
         uservo.hp = this.parentUserVo.allhpMax;
         uservo.hpMax = this.parentUserVo.allhpMax;
         uservo.toughness = this.parentUserVo.toughness;
         uservo.mpMax = this.parentUserVo.allmpMax;
         uservo.phyDef = this.parentUserVo.phyDef;
         uservo.dodge = this.parentUserVo.dodge;
         uservo.guardian = this.parentUserVo.guardian;
         _loc4_.setSummon(summonSkill);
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
         _loc4_.Follow(parentUserVo);
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
      }
      
      override protected function endInit() : void
      {
         this.parentGameObject = null;
         this.parentUserVo = null;
      }
   }
}

