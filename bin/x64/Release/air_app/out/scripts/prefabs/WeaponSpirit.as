package prefabs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import models.vo.WeaponSpiritUserVO;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.players.ItemVo;
   import nape.phys.Material;
   import prefabs.scripts.WeaponSpiritEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.weaponspirit.W280003001;
   
   public class WeaponSpirit extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var parentGameObject:GameObject;
      
      private var itemvo:ItemVo;
      
      private var uid:Number;
      
      private var ps:int;
      
      private var roleUserVo:UserVO;
      
      private var levP:LevelParam;
      
      public function WeaponSpirit(param1:ItemVo, param2:UserVO, param3:GameObject, param4:int, param5:int, param6:int, param7:LevelParam = null)
      {
         this.levP = param7;
         this.roleUserVo = param2;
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
         _loc9_.name = "weaponSpirit_" + param2.userId + "_" + this.ps;
         _loc9_.type = "ObjectVo";
         _loc9_.createAtInit = true;
         _loc9_.rotation = 0;
         _loc8_.active = true;
         _loc8_.body = true;
         _loc8_.bodyType = "kc";
         _loc8_.direction = 1;
         _loc8_.tag = "weaponSpirit";
         _loc8_["zSort"] = 18001;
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
            _resvo = ModelManager.getWeaponSpiritResVo(itemvo.id,itemvo.step);
         }
         return _resvo.getManNormalURL();
      }
      
      override protected function start() : void
      {
         super.start();
      }
      
      override protected function onReady(param1:ManResourceVO) : void
      {
         this.onReady1(param1);
      }
      
      override protected function onReady1(param1:ManResourceVO) : void
      {
         if(_resvo.battle && _resvo.battle != "")
         {
            super.onReady1(param1);
         }
         else
         {
            start();
         }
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
         var _loc3_:WeaponSpiritVo = null;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc6_:SkillConfigVO = null;
         var _loc1_:Vector.<SkillConfigVO> = undefined;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         super.beforeInit();
         if(!manConfig)
         {
            manConfig = new RoleConfigVO();
            manConfig.id = itemvo.id;
            manConfig.resourceId = _resvo.id;
            manConfig.moveType = 2;
            _loc3_ = ModelManager.getWeaponSpiritConfigVO(itemvo.id,itemvo.step);
            manConfig.classType = _loc3_.classType;
            if(_loc3_.skills)
            {
               _loc5_ = _loc3_.skills.split(";");
               _loc4_ = _loc5_.concat();
               _loc2_ = _loc3_.initCds.split(";");
               manConfig.skill1 = int(_loc5_.shift());
               if(_loc5_.length > 0)
               {
                  manConfig.skill2 = int(_loc5_.shift());
               }
               if(_loc5_.length > 0)
               {
                  manConfig.skill3 = int(_loc5_.shift());
               }
               if(_loc5_.length > 0)
               {
                  manConfig.skill4 = int(_loc5_.shift());
               }
               if(_loc5_.length > 0)
               {
                  manConfig.skill5 = int(_loc5_.shift());
               }
               _loc1_ = itemvo.GetSkillVOs();
               if(!_loc1_)
               {
                  _loc1_ = new Vector.<SkillConfigVO>();
                  _loc7_ = 0;
                  while(_loc7_ < _loc4_.length)
                  {
                     _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_[_loc7_]);
                     _loc1_.push(_loc6_);
                     _loc7_++;
                  }
               }
               _loc9_ = 0;
               while(_loc9_ < _loc1_.length)
               {
                  _loc6_ = _loc1_[_loc9_];
                  if(_loc6_)
                  {
                     _loc6_ = _loc6_.clone();
                     _loc6_.owner = "weaponSpirit";
                     _loc8_ = 0;
                     while(_loc8_ < _loc6_.subs.length)
                     {
                        _loc6_.subs[_loc8_].owner = "weaponSpirit";
                        _loc6_.subs[_loc8_].resourceId = _loc6_.resourceId;
                        _loc8_++;
                     }
                     _loc6_.curCd = _loc2_.shift();
                     manConfig.buildSkills(_loc6_,ActionState["SKILL" + (_loc9_ + 1)]);
                  }
                  _loc9_++;
               }
            }
         }
         this.objectVo.properties["dres"] = getAssetUrl();
      }
      
      override protected function inInit() : void
      {
         var _loc4_:ManResourceVO = null;
         _loc4_ = null;
         var _loc5_:String = null;
         var _loc2_:SkillConfigVO = null;
         super.inInit();
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.collisionMask = 0;
         var _loc3_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc4_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
            if(_loc4_)
            {
               _loc3_ = _loc4_;
            }
         }
         if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            _loc4_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
            if(_loc4_)
            {
               _loc3_ = _loc4_;
            }
         }
         var _loc7_:Class = WeaponSpiritEntity;
         if(manConfig.classType > 0)
         {
            W280003001;
            _loc5_ = "viewers.entitys.weaponspirit.W" + manConfig.classType;
            _loc7_ = getDefinitionByName(_loc5_) as Class;
         }
         var _loc6_:WeaponSpiritEntity = new _loc7_(false,manConfig,_loc3_,false,false,this.gameObject.campId);
         var _loc1_:WeaponSpiritVo = ModelManager.getWeaponSpiritConfigVO(itemvo.id,itemvo.step);
         manConfig.walkSpeed = _loc1_.walkSpeed || 250;
         _loc6_.SetFollowOffset(_loc1_.followOffset);
         _loc6_.itemVo = itemvo;
         uservo = WeaponSpiritUserVO.buildFormConfigVo(manConfig);
         uservo.level = _loc1_.lv;
         _loc6_.userVo = uservo;
         uservo.userId = uid;
         uservo.campId = this.roleUserVo.campId;
         uservo.ps = this.ps;
         uservo.charId = manConfig.id;
         uservo.canAddHp = false;
         uservo.addXpUservo = this.roleUserVo;
         uservo.addXiXueUservo = this.roleUserVo;
         uservo.addXiMpUservo = this.roleUserVo;
         uservo.configVo.superMan = true;
         uservo.configVo.addBuff = false;
         WeaponSpiritUserVO(uservo).itemvo = this.itemvo;
         _loc6_.userVo.type = "monster";
         _loc6_.setSummon(summonSkill);
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(manConfig.moveType == 1)
         {
            _loc6_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc6_);
         gameObject.parentGameObject = this.parentGameObject;
         gameObject.name = "weaponSpirit_" + this.roleUserVo.userId + "_" + this.roleUserVo.ps;
         gameObject.buffTagetType = "8";
         _loc6_.FollowUvo(this.roleUserVo);
         for(var _loc8_:String in manConfig.skills)
         {
            if(!(_loc8_ == "appear" || _loc8_ == "protect"))
            {
               _loc2_ = manConfig.skills[_loc8_];
               if(!_loc2_.atkRange)
               {
                  throw new NullError("sk.atkRange=null" + _loc2_.name + _loc2_.id + _loc6_.userVo.configVo.name);
               }
               gameObject.addComponent(new AttackRecViewControl(_loc8_,_loc2_.atkRange,BattleMapBase.ShowViewRectangle));
            }
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
      }
   }
}

