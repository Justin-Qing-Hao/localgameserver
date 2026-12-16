package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class HitBall extends ComponentBase
   {
      
      private var rigid:RigidBody;
      
      private var hitCd:Number;
      
      private var currHitCd:Number;
      
      private var hitBallAddMyBuffIds:Array;
      
      public function HitBall(param1:Number, param2:Array)
      {
         super();
         this.hitCd = param1;
         this.currHitCd = 0;
         this.hitBallAddMyBuffIds = param2;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Vector2D = this.gameObject.Position.clone();
         _loc1_.y += 50;
         rigid = new RigidBody("kc",_loc1_);
         rigid.addCircleCollider(30,0,0);
         this.gameObject.addComponent(rigid);
         rigid.collisionGroup = 256;
         rigid.collisionMask = 0;
         rigid.setSensor(true,256,2 | 0x100000);
         rigid.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.currHitCd > 0)
         {
            this.currHitCd -= param1;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc5_:GameObject = null;
         var _loc4_:CharEntity = null;
         var _loc6_:CharEntity = null;
         var _loc2_:int = 0;
         var _loc3_:Vector2D = null;
         var _loc7_:int = 0;
         if(this.currHitCd > 0)
         {
            return;
         }
         super.OnSensorEnter(param1);
         if(param1.body == this.rigid)
         {
            if(param1.otherGameObject && param1.otherGameObject.tags.indexOf("player") > -1)
            {
               _loc5_ = param1.otherGameObject;
               _loc4_ = _loc5_.getComponent(CharEntity) as CharEntity;
               _loc6_ = this.gameObject.getComponent(CharEntity) as CharEntity;
               if(_loc4_.GetCurrentActionState() != "runNormal")
               {
                  return;
               }
               this.onHitBallBeforeRemoveSkill1(_loc6_);
               _loc2_ = _loc5_.DirectionX;
               _loc3_ = _loc6_.GetDirection();
               _loc3_.x = _loc2_;
               _loc6_.SetDirection(_loc3_);
               _loc6_.ToAttack("skill1");
               this.currHitCd = this.hitCd;
               _loc7_ = 0;
               while(_loc7_ < this.hitBallAddMyBuffIds.length)
               {
                  BuffManager.getIns().createBuffs(this.hitBallAddMyBuffIds[_loc7_],_loc6_,_loc4_);
                  _loc7_++;
               }
            }
         }
      }
      
      private function onHitBallBeforeRemoveSkill1(param1:CharEntity) : void
      {
         var _loc3_:SkillEntity = null;
         var _loc2_:Vector.<SkillEntity> = SkillEntity.getByParents(param1);
         while(_loc2_.length > 0)
         {
            _loc3_ = _loc2_.shift();
            _loc3_.ga.Destroy();
         }
         param1.body.Velocity.setXY(0,0);
         param1.ToIdle();
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
      }
      
      override public function Destroy() : void
      {
         this.rigid = null;
         this.hitBallAddMyBuffIds = null;
         super.Destroy();
      }
   }
}

