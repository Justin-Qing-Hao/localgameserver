package viewers.entitys.weapons
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   
   public class C extends ComponentBase
   {
      
      private var _isColliGround:Boolean;
      
      public function C()
      {
         super();
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         trace("OnCollisionEnter : " + param1);
         super.OnCollisionEnter(param1);
         this._isColliGround = true;
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         trace("OnCollisionExit : " + param1);
         super.OnCollisionExit(param1);
         this._isColliGround = false;
      }
      
      public function get isColliGround() : Boolean
      {
         return _isColliGround;
      }
   }
}

