package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   
   public class E90901 extends ManEntity
   {
      
      public function E90901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.body.enableGrav(false);
         ToPlayAppear();
         body.collisionGroup = 256;
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "appear")
         {
            ToWalk(Vector2D.weak(0,1));
            SetVelocity(Vector2D.weak(0,1).multiply(MaxSpeed));
            ToPlayWalk();
         }
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         if(!(param1.otherGameObject.campId > 0 && param1.otherGameObject.campId != this.gameObject.campId))
         {
            if(param1.otherGameObject.campId > 0 && param1.otherGameObject.campId == this.gameObject.campId)
            {
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(onGround && CurrentState == "walk")
         {
            ToWalk(Vector2D.zero);
            ToPlayIdle();
         }
      }
   }
}

