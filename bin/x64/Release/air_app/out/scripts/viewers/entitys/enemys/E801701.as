package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import nape.geom.Vec2;
   import prefabs.scripts.MonsterEntity;
   
   public class E801701 extends MonsterEntity
   {
      
      private var skill4_2:GameObject;
      
      private var skill4_2Speed:int;
      
      private var skill42Frame:int;
      
      public function E801701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:int = 0;
         if(param3.shootAssetLink == "skill4_2")
         {
            this.skill4_2 = param1;
            _loc4_ = 100;
            if(param3.skillConfig.custom)
            {
               this.skill4_2Speed = param3.skillConfig.custom.skill4_2Speed || 100;
            }
            this.skill42Frame = 9;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(skill42Frame > 0)
         {
            skill42Frame = skill42Frame - 1;
            if(skill42Frame <= 0)
            {
               if(!skill4_2.deleted)
               {
                  skill42Frame = 9;
                  this.skill24SeekPlayer();
               }
            }
         }
      }
      
      private function skill24SeekPlayer() : void
      {
         var _loc4_:GameObject = null;
         var _loc3_:int = 0;
         var _loc5_:RigidBody = null;
         var _loc1_:Vec2 = null;
         var _loc6_:int = 0;
         var _loc2_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(_loc2_[_loc6_])
            {
               _loc4_ = _loc2_[_loc6_];
               break;
            }
            _loc6_++;
         }
         if(_loc4_)
         {
            _loc3_ = 0;
            if(this.skill4_2.Position.x > _loc4_.Position.x)
            {
               _loc3_ = -1;
            }
            else if(this.skill4_2.Position.x < _loc4_.Position.x)
            {
               _loc3_ = 1;
            }
            _loc5_ = this.skill4_2.getComponent(RigidBody) as RigidBody;
            _loc1_ = new Vec2(this.skill4_2Speed * _loc3_);
            _loc5_.body.velocity = _loc1_;
         }
      }
   }
}

