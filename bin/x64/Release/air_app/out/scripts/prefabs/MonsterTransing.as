package prefabs
{
   import com.wdcgame.engine.animation.MovieClipAdvance;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.entitys.ViewRecControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import prefabs.controls.ManTransingFrameControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.enemys.E20806;
   import viewers.entitys.enemys.E9003;
   import viewers.entitys.enemys.E90901;
   
   public class MonsterTransing extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var otherData:Object;
      
      private var enabledCheckPlatform:Boolean;
      
      public function MonsterTransing(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.otherData = param4;
         this.enabledCheckPlatform = param5;
         if(GameData.isDebug)
         {
            if(param1.properties.manId == 80601)
            {
               param1.properties["aiId"] = 0;
            }
         }
         this.uservo = param2;
         this.manConfig = this.uservo.configVo as RoleConfigVO;
         super(param1);
      }
      
      override protected function start() : void
      {
         if(manConfig && manConfig.showAppear > 0)
         {
            showAppear(manConfig.showAppear);
            return;
         }
         super.start();
      }
      
      private function showAppear(param1:int) : void
      {
         var _loc3_:Class = ModelManager.getMissionClass("appear" + param1);
         var _loc2_:MovieClip = new _loc3_();
         GameFrame.scene.addChild(_loc2_);
         _loc2_.x = getPositon().x;
         _loc2_.y = getPositon().y;
         new MovieClipAdvance(_loc2_,false,onAppearComplete);
      }
      
      private function onAppearComplete(param1:MovieClipAdvance) : void
      {
         if(param1.mc)
         {
            param1.mc.parent.removeChild(param1.mc);
         }
         if(this.gameObject.deleted)
         {
            return;
         }
         super.start();
      }
      
      override protected function inInit() : void
      {
         var _loc11_:* = undefined;
         var _loc10_:HBRigidBody = null;
         var _loc3_:ManResourceVO = null;
         var _loc5_:String = null;
         var _loc1_:SkillConfigVO = null;
         super.inInit();
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(!BattleModelManager.getIns().levelInfo)
         {
            return;
         }
         if(manConfig.moveType != 2)
         {
            rigidBody.addCollisionMask(512);
         }
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.body.isBullet = true;
         this.rigidBody.addCircleCollider(20,0,-20);
         this.rigidBody.addBoxCollider(0,-50,40,70);
         this.rigidBody.addCollisionMask(16384);
         this.rigidBody.addCollisionMask(256);
         this.rigidBody.addCollisionMask(65536);
         this.rigidBody.addCollisionMask(1024);
         this.rigidBody.addCollisionMask(512);
         this.rigidBody.addCollisionMask(CollisionGroup.CEILING);
         this.rigidBody.addCollisionMask(CollisionGroup.groundNoMonster);
         if(this.gameObject.campId == 1)
         {
            this.rigidBody.addCollisionMask(CollisionGroup.SKILL_MONSTER);
         }
         else if(this.gameObject.campId == 2)
         {
            this.rigidBody.addCollisionMask(CollisionGroup.SKILL_ROLE);
         }
         this.rigidBody.addCollisionMask(4096);
         if(manConfig.collisonItemWall)
         {
            rigidBody.addCollisionMask(CollisionGroup.ITEM_WALL);
         }
         manConfig.fixedDirection = this.objectVo.properties["fixedDirection"];
         _loc10_ = new HBRigidBody("kc",this.gameObject.Position,this.gameObject,manres,manConfig.bodyRec);
         _loc10_.addBoxCollider(0,0,1,1);
         _loc10_.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            _loc10_.collisionGroup = 1048576;
            _loc10_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc10_.addCollisionMask(CollisionGroup.SKILL_3);
            _loc10_.setSensor(true,1048576,_loc10_.collisionMask);
         }
         else if(this.gameObject.campId == 1)
         {
            _loc10_.collisionGroup = 2;
            _loc10_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc10_.addCollisionMask(4194304);
            _loc10_.setSensor(true,_loc10_.collisionGroup,_loc10_.collisionMask);
         }
         else if(this.gameObject.campId == 3)
         {
            _loc10_.collisionGroup = 16777216;
            _loc10_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc10_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc10_.setSensor(true,_loc10_.collisionGroup,_loc10_.collisionMask);
         }
         this.gameObject.addComponent(_loc10_);
         var _loc2_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc3_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
            _loc2_ = _loc3_;
         }
         var _loc7_:Class = MonsterEntity;
         if(manConfig.classType > 0)
         {
            E20806;
            E9003;
            E90901;
            _loc5_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc7_ = getDefinitionByName(_loc5_) as Class;
         }
         var _loc6_:ManEntity = new _loc7_(true,manConfig,_loc2_,true,this.enabledCheckPlatform,this.gameObject.campId);
         _loc6_.userVo = this.uservo;
         _loc6_.jumpTotal = this.manConfig.jumpMax;
         if(_loc6_.userVo.level < 1)
         {
            _loc6_.userVo.level = 1;
         }
         _loc6_.userVo.type = "monster";
         _loc6_.userVo.campId = this.gameObject.campId;
         summonSkill = new SkillParam();
         var _loc4_:Object = MonsterRoleProxy.getConfigObjectById(this.uservo.charId);
         var _loc8_:Array = _loc4_.cardTime.split(";");
         summonSkill.summonSurvivalTime = _loc8_[this.uservo.level - 1];
         this.uservo.enduranceMax = summonSkill.summonSurvivalTime;
         this.uservo.endurance = this.uservo.enduranceMax;
         this.uservo.level = this.uservo.playerUserVo.level;
         _loc6_.setSummon(summonSkill);
         _loc6_.setOther(this.otherData);
         _loc6_.userVo.isUnionBoss = objectVo.properties.isUnionBoss;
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
         _loc6_.jumpForce = manConfig.jumpSpeed1;
         this.gameObject.addComponent(new ManTransingFrameControl("role"));
         if(manConfig.viewRangePatorl.width != 0)
         {
            gameObject.addComponent(new ViewRecControl(manConfig.viewRangePatorl,BattleMapBase.ShowViewRectangle));
         }
         if(manConfig.viewRangeAtt && manConfig.viewRangeAtt.width != 0)
         {
            gameObject.addComponent(new AttackRecViewControl("attack1",manConfig.viewRangeAtt,BattleMapBase.ShowViewRectangle));
         }
         for(var _loc9_:String in this.uservo.configVo.skills)
         {
            if(!(_loc9_ == "appear" || _loc9_ == "protect"))
            {
               _loc1_ = this.uservo.configVo.skills[_loc9_];
               if(_loc1_)
               {
                  _loc1_.level = this.uservo.level;
               }
               if(!_loc1_.atkRange)
               {
                  throw new NullError("sk.atkRange=null" + _loc1_.name + _loc1_.id + _loc6_.userVo.configVo.name);
               }
               gameObject.addComponent(new AttackRecViewControl(_loc9_,_loc1_.atkRange,BattleMapBase.ShowViewRectangle));
            }
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
      }
   }
}

