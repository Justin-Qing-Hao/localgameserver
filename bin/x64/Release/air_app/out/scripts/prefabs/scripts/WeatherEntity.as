package prefabs.scripts
{
   import com.wdcgame.engine.animation.IAnimatable;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   
   public class WeatherEntity extends Sprite implements IAnimatable
   {
      
      public static const RAIN:String = "rain";
      
      public static const SNOW:String = "snow";
      
      public var SpeedX:Number;
      
      public var SpeedY:Number;
      
      private var maxX:int;
      
      private var maxY:int;
      
      private var bottomY:int;
      
      private var _time:Number;
      
      private var dir:int = 1;
      
      private var na:String;
      
      private var startY:int;
      
      public var roationSpeed:Number;
      
      private var bp:Bitmap;
      
      private var bpmc:Sprite;
      
      public var ang:int = 60;
      
      private var _screenWidth:int;
      
      public function WeatherEntity(param1:String, param2:int)
      {
         super();
         this.startY = param2;
         this.na = param1;
         if(this.na == "snow")
         {
         }
      }
      
      public function setMaxSpeed(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Bitmap = null;
         this.bottomY = param3;
         this.maxX = param1;
         if(param1 < 0)
         {
            dir = -1;
         }
         this.maxX = Math.abs(this.maxX);
         this.maxY = param2;
         var _loc5_:int = 0;
         while(_loc5_ < this.numChildren)
         {
            _loc4_ = this.getChildAt(_loc5_) as Bitmap;
            if(_loc4_)
            {
               if(this.na == "rain")
               {
                  _loc4_.width = Math.random() * 100 + 50;
               }
               else if(this.na == "snow")
               {
                  _loc4_.scaleX = _loc4_.scaleY = Math.random();
                  _loc4_.y = _loc4_.height / 2;
               }
               _loc4_.x = _loc4_.width / 2;
               this.bp = _loc4_;
               break;
            }
            _loc5_++;
         }
         randomSpeed();
      }
      
      private function randomSpeed() : void
      {
         var _loc2_:Number = 60;
         var _loc1_:Number = this.ang + 10 * Math.random();
         var _loc4_:Number = _loc1_ / 180 * 3.141592653589793;
         var _loc3_:Number = Math.random() * maxX / 2 + maxX;
         SpeedX = Math.cos(_loc4_) * _loc3_;
         SpeedX *= this.dir;
         SpeedY = Math.sin(_loc4_) * _loc3_;
         if(_loc3_ == 0 && maxY != 0)
         {
            SpeedY = Math.random() * maxY;
         }
         this.rotation = _loc1_ * this.dir;
         if(_loc1_ < 90)
         {
         }
         this.alpha = Math.random() + 0.2;
      }
      
      public function advanceTime(param1:Number) : void
      {
         this.x += SpeedX;
         this.y += SpeedY;
         if(isNaN(this.roationSpeed) == false)
         {
            if(!this.bpmc && this.bp)
            {
               this.bpmc = new Sprite();
               this.addChild(this.bpmc);
               this.bpmc.addChild(this.bp);
               this.bp.x = -this.bp.width / 2;
               this.bp.y = -this.bp.height / 2;
            }
            this.bpmc.rotation += param1 * this.roationSpeed;
         }
         if(this.y >= bottomY)
         {
            reStart();
         }
         if(_time > 0)
         {
            _time -= param1;
         }
         if(_time < 0 && _time > -999)
         {
            destory();
         }
      }
      
      public function destory() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      private function reStart() : void
      {
         randomSpeed();
         this.y = -100 + this.startY;
         this.x = -300 + Math.random() * (_screenWidth + 300);
      }
      
      public function setTime(param1:int) : void
      {
         _time = param1;
      }
      
      public function setScreenWidth(param1:int) : void
      {
         _screenWidth = param1;
      }
   }
}

