package prefabs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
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
   import models.vo.FairyUserVO;
   import models.vo.UserVO;
   import models.vo.fairy.FairyTrainHelperVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import nape.phys.Material;
   import prefabs.scripts.FairyEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.fairy.F190060001;
   import viewers.entitys.fairy.F190070001;
   import viewers.entitys.fairy.F190110001;
   import viewers.entitys.fairy.F190120001;
   import viewers.entitys.petelf.P240120101;
   import viewers.entitys.petelf.P240200101;
   
   public class Fairy extends PrefabBasic
   {
      
      F190060001;
      F190070001;
      F190110001;
      P240120101;
      P240200101;
      F190120001;
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var parentGameObject:GameObject;
      
      private var itemvo:ItemVo;
      
      private var uid:Number;
      
      private var ps:int;
      
      private var roleUserVo:UserVO;
      
      private var levP:LevelParam;
      
      public function Fairy(param1:ItemVo, param2:UserVO, param3:GameObject, param4:int, param5:int, param6:int, param7:LevelParam = null)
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
         _loc9_.name = "fairy_" + param2.userId + "_" + this.ps;
         _loc9_.type = "ObjectVo";
         _loc9_.createAtInit = true;
         _loc9_.rotation = 0;
         _loc8_.active = true;
         _loc8_.body = true;
         _loc8_.bodyType = "kc";
         _loc8_.direction = 1;
         _loc8_.tag = "fairy";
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
            _resvo = ModelManager.getFairyResVo(itemvo.id,itemvo.step);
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
         if(levP.Config.isTown)
         {
            start();
         }
         else
         {
            super.onReady1(param1);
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
         var _loc2_:FairyVo = null;
         var _loc3_:Array = null;
         var _loc1_:Vector.<SkillConfigVO> = undefined;
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         super.beforeInit();
         if(!manConfig)
         {
            manConfig = new RoleConfigVO();
            manConfig.id = itemvo.id;
            manConfig.resourceId = _resvo.id;
            manConfig.moveType = 2;
            _loc2_ = ModelManager.getFairyConfigVO(itemvo.id,itemvo.step);
            manConfig.classType = _loc2_.classType;
            _loc3_ = _loc2_.skills.split(";");
            manConfig.skill1 = int(_loc3_.shift());
            manConfig.summonHideMySelf = _loc2_.summonHideMySelf;
            if(_loc3_.length > 0)
            {
               manConfig.skill2 = int(_loc3_.shift());
            }
            if(_loc3_.length > 0)
            {
               manConfig.skill3 = int(_loc3_.shift());
            }
            if(_loc3_.length > 0)
            {
               manConfig.skill4 = int(_loc3_.shift());
            }
            if(_loc3_.length > 0)
            {
               manConfig.skill5 = int(_loc3_.shift());
            }
            _loc1_ = itemvo.GetSkillVOs();
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc4_ = _loc1_[_loc5_];
               if(_loc4_)
               {
                  manConfig.buildSkills(_loc4_.clone(),ActionState["SKILL" + (_loc5_ + 1)]);
               }
               _loc5_++;
            }
         }
         this.objectVo.properties["dres"] = getAssetUrl();
      }
      
      override protected function inInit() : void
      {
         var _loc10_:ManResourceVO = null;
         _loc10_ = null;
         var _loc13_:String = null;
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
            _loc10_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
            if(_loc10_)
            {
               _loc3_ = _loc10_;
            }
         }
         if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            _loc10_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
            if(_loc10_)
            {
               _loc3_ = _loc10_;
            }
         }
         var _loc15_:Class = FairyEntity;
         if(manConfig.classType > 0)
         {
            _loc13_ = "viewers.entitys.fairy.F" + manConfig.classType;
            _loc15_ = getDefinitionByName(_loc13_) as Class;
         }
         var _loc5_:FairyEntity = new _loc15_(false,manConfig,_loc3_,false,false,this.gameObject.campId);
         var _loc1_:FairyVo = ModelManager.getFairyConfigVO(itemvo.id,itemvo.step);
         manConfig.walkSpeed = _loc1_.walkSpeed;
         _loc5_.SetFollowOffset(_loc1_.followOffset);
         _loc5_.SetAddSpeedDist(_loc1_.addSpeedDist);
         _loc5_.itemVo = itemvo;
         uservo = FairyUserVO.buildFormConfigVo(manConfig);
         uservo.level = itemvo.level;
         _loc5_.userVo = uservo;
         uservo.userId = uid;
         uservo.campId = this.roleUserVo.campId;
         uservo.ps = this.ps;
         uservo.charId = manConfig.id;
         var _loc11_:FairyTrainHelperVo = ItemVoManager.getIns().fairyTrainHelperVo;
         var _loc16_:ItemVo = itemvo.train;
         var _loc17_:int = 0;
         var _loc6_:int = 0;
         var _loc18_:int = 0;
         var _loc8_:int = 0;
         if(_loc11_ && _loc16_)
         {
            _loc17_ = _loc16_.atk * _loc11_.atkCoefficient;
            _loc6_ = _loc16_.critical * _loc11_.criticalCoefficient;
            _loc18_ = _loc16_.hit * _loc11_.hitCoefficient;
            _loc8_ = _loc16_.lucky * _loc11_.luckyCoefficient;
         }
         var _loc14_:int = Unify.round(Number(_loc1_.atk) + (itemvo.level - 1) * Number(_loc1_.atkAdd));
         var _loc9_:int = Unify.round(Number(_loc1_.critical) + (itemvo.level - 1) * Number(_loc1_.criticalAdd));
         var _loc12_:int = Unify.round(Number(_loc1_.hit) + (itemvo.level - 1) * Number(_loc1_.hitAdd));
         var _loc4_:int = Unify.round(Number(_loc1_.lucky) + (itemvo.level - 1) * Number(_loc1_.luckyAdd));
         uservo.atk = _loc14_ + _loc17_;
         uservo.critical = _loc9_ + _loc6_;
         uservo.hit = _loc12_ + _loc18_;
         uservo.lucky = _loc4_ + _loc8_;
         uservo.canAddHp = false;
         uservo.addXpUservo = this.roleUserVo;
         uservo.addXiXueUservo = this.roleUserVo;
         uservo.addXiMpUservo = this.roleUserVo;
         uservo.configVo.superMan = true;
         uservo.configVo.addBuff = false;
         FairyUserVO(uservo).itemvo = this.itemvo;
         _loc5_.userVo.type = "monster";
         _loc5_.setSummon(summonSkill);
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(manConfig.moveType == 1)
         {
            _loc5_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc5_);
         gameObject.parentGameObject = this.parentGameObject;
         gameObject.name = "fairy_" + this.roleUserVo.userId + "_" + this.roleUserVo.ps;
         _loc5_.FollowUvo(this.roleUserVo);
         for(var _loc7_:String in manConfig.skills)
         {
            if(!(_loc7_ == "appear" || _loc7_ == "protect"))
            {
               _loc2_ = manConfig.skills[_loc7_];
               if(!_loc2_.atkRange)
               {
                  throw new NullError("sk.atkRange=null" + _loc2_.name + _loc2_.id + _loc5_.userVo.configVo.name);
               }
               gameObject.addComponent(new AttackRecViewControl(_loc7_,_loc2_.atkRange,BattleMapBase.ShowViewRectangle));
            }
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
      }
   }
}

