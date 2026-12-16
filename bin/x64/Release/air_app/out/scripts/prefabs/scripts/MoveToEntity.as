package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class MoveToEntity extends ComponentBase
   {
      
      private var active_bossDead:Boolean;
      
      private var _moveBody:RigidBody;
      
      private var _movetoY:Number;
      
      private var _moveDir:int;
      
      public function MoveToEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _moveBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         move();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(isNaN(_movetoY) == false)
         {
            if(_moveBody && _moveBody.deleted == false)
            {
               _moveBody.Velocity = new Vector2D(0,_moveDir * 60);
               if(_moveDir == -1)
               {
                  if(_moveBody.position.y <= _movetoY)
                  {
                     _moveBody.Velocity = Vector2D.zero;
                     _moveBody.gameObject.setPosition(Vector2D.weak(_moveBody.gameObject.Position.x,_movetoY));
                     _movetoY = NaN;
                     this.Destroy();
                  }
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      private function move() : void
      {
         if(this.gameObject.objectVo.properties.hasOwnProperty("activeY"))
         {
            _movetoY = this.gameObject.objectVo.properties.activeY;
            _moveDir = _movetoY - this.gameObject.Position.y > 0 ? 1 : -1;
         }
      }
   }
}

