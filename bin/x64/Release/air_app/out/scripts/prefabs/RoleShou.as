package prefabs
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import prefabs.controls.ManShouFrameControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.ShouManEntity;
   import viewers.entitys.enemys.E500309;
   
   public class RoleShou extends PrefabBasic
   {
      
      private var char:ManEntity;
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      public function RoleShou(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.uservo = param2;
         param1.properties.elasticity = 0.3;
         super(param1);
      }
      
      override protected function inInit() : void
      {
         var _loc3_:String = null;
         var _loc5_:ResourceVO = null;
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.body.isBullet = true;
         this.rigidBody.addCircleCollider(20,0,-20);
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
         this.rigidBody.addCollisionMask(4096);
         var _loc2_:Rectangle = new Rectangle(0,0,1,1);
         var _loc4_:RigidBody = new HBRigidBody("kc",this.gameObject.Position.clone(),this.gameObject,null,_loc2_);
         this.gameObject.addComponent(_loc4_);
         _loc4_.addBoxCollider(_loc2_.x,_loc2_.y,_loc2_.width,_loc2_.height);
         _loc4_.allowRotation = false;
         _loc4_.collisionGroup = CollisionGroup.SKILL_ROLE;
         _loc4_.collisionMask = 1048576;
         _loc4_.setSensor(true,CollisionGroup.SKILL_ROLE,1048576);
         var _loc1_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
         if(!_loc1_)
         {
         }
         char = new ShouManEntity(true,this.uservo.configVo,_loc1_,true,true,this.uservo.campId);
         char.setSummon(summonSkill);
         char.userVo = this.uservo;
         this.uservo.xpMax = CommonConfig.xpMax;
         char.jumpForce = this.manConfig.jumpSpeed1;
         this.gameObject.addComponent(char);
         this.gameObject.addComponent(new ManShouFrameControl("role"));
         if(!summonSkill && uservo.equipments.title != null)
         {
            _loc5_ = ResourceManager.getIns().getTitleResourceByUserVo(uservo);
            if(_loc5_)
            {
               _loc3_ = _loc5_.getIcon1Url();
               char.showManTitle(_loc3_);
            }
         }
         this.gameObject.moveType = 1;
         BattleModelManager.getIns().addEntity(this.gameObject,this.gameObject.campId);
         E500309;
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         char.ToPlayIdle();
      }
   }
}

