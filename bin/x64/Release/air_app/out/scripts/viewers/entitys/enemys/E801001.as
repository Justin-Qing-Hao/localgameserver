package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   
   public class E801001 extends ManEntity
   {
      
      private var _ctime:Number = 0;
      
      private var _hasAddSpeed:Boolean;
      
      public function E801001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         _loc2_ = 0;
         super.doInAdvance(param1);
         if(this.CurrentState == "attack2" && this._animator.currentFrame >= 15)
         {
            this.Display.graphics.clear();
            this.Display.graphics.moveTo(58 * this.GetDirection().x,-50);
            this.Display.graphics.lineStyle(2,16777215);
            _ctime += param1;
            _loc3_ = _ctime * 800 * this.GetDirection().x;
            _loc2_ = -50;
            this.Display.graphics.lineTo(_loc3_,_loc2_);
         }
         else if(this.CurrentState == "attack3")
         {
            if(this._animator.currentFrame >= 12)
            {
               this.Display.graphics.clear();
               this.Display.graphics.moveTo(58 * this.GetDirection().x,-50);
               this.Display.graphics.lineStyle(2,16777215);
               _ctime -= param1;
               if(_ctime > 0.06)
               {
                  _loc3_ = _ctime * 800 * 1.5 * this.GetDirection().x;
                  _loc2_ = -50;
                  this.Display.graphics.lineTo(_loc3_,_loc2_);
                  this.addOtherSpeed(true);
               }
               else
               {
                  this.addOtherSpeed(false);
               }
            }
         }
         else
         {
            this.Display.graphics.clear();
            _ctime = 0;
            this.addOtherSpeed(false);
         }
      }
      
      private function addOtherSpeed(param1:Boolean) : void
      {
         if(this._hasAddSpeed == param1)
         {
            return;
         }
         this._hasAddSpeed = param1;
         if(param1)
         {
            this.gameObject.AddOtherVelocity(new Vector2D(1200 * this.GetDirection().x,0));
         }
         else
         {
            this.gameObject.AddOtherVelocity(new Vector2D(-1200 * this.GetDirection().x,0));
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
   }
}

