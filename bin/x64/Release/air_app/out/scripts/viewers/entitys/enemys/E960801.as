package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import nape.phys.Material;
   import prefabs.scripts.MonsterEntity;
   
   public class E960801 extends MonsterEntity
   {
      
      private var _skillParam3:SkillParam;
      
      private var skill3Ga:GameObject;
      
      private var newSkill3Ga:GameObject;
      
      public function E960801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc8_:SkillConfigVO = null;
         var _loc3_:Vector.<SkillParam> = undefined;
         var _loc9_:SkillParam = null;
         var _loc7_:String = null;
         var _loc10_:GameObject = null;
         var _loc2_:RigidBody = null;
         var _loc6_:Material = null;
         var _loc4_:RigidBody = null;
         var _loc5_:RigidBody = null;
         super.doInAdvance(param1);
         if(!_skillParam3)
         {
            _loc8_ = getSkillConfigVoByAnimationName("skill3");
            _loc3_ = SkillProxy.BuildSKillParam(_loc8_);
            _skillParam3 = _loc9_ = _loc3_[1];
         }
         if(skill3Ga && skill3Ga.deleted)
         {
            if(newSkill3Ga)
            {
               newSkill3Ga.Destroy();
            }
            newSkill3Ga = null;
            skill3Ga = null;
         }
         if(!skill3Ga || skill3Ga.deleted)
         {
            _loc7_ = this.userVo.Id + "_" + _skillParam3.type + "_+skillid=" + _skillParam3.skillConfig.id.toString() + "_skill3";
            _loc10_ = GameObject.FindGameObjectByName(_loc7_);
            if(_loc10_)
            {
               skill3Ga = _loc10_;
               _loc2_ = new RigidBody("dy",_loc10_.Position.clone());
               _loc2_.addCircleCollider(50,0,0);
               _loc2_.collisionGroup = 1;
               _loc2_.enableGrav(false);
               _loc2_.allowRotation = true;
               _loc6_ = Material.ice();
               _loc6_.elasticity = 1;
               _loc2_.material = _loc6_;
               _loc2_.collisionMask = 0x0400 | 0x0100;
               newSkill3Ga = new GameObject();
               newSkill3Ga.name = "newSkill3Ga";
               newSkill3Ga.addComponent(_loc2_);
               newSkill3Ga.Awake();
               newSkill3Ga.start();
               _loc2_.Velocity = _loc10_.Velocity.clone();
               _loc4_ = _loc10_.getComponent(RigidBody) as RigidBody;
               _loc4_.Velocity = new Vector2D(0,0);
               _loc4_.updateEnabled = false;
            }
         }
         if(newSkill3Ga && skill3Ga)
         {
            _loc5_ = skill3Ga.getComponent(RigidBody) as RigidBody;
            _loc5_.position = skill3Ga.Position.clone();
            skill3Ga.Position = newSkill3Ga.Position.clone();
            skill3Ga.rotation = 180 + newSkill3Ga.rotation;
         }
      }
   }
}

