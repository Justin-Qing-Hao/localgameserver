package modules.utils
{
   import flash.display.MovieClip;
   import modules.basic.BasicView;
   
   public class NumberCom extends BasicView
   {
      
      public var isCenter:Boolean = false;
      
      public var digit:int = 1;
      
      protected var _number:int = 0;
      
      protected var _ts:Class;
      
      protected var _items:Vector.<MovieClip>;
      
      protected var _intervel:Number = 0;
      
      public function NumberCom()
      {
         super();
      }
      
      public function setTextures(param1:Class) : void
      {
         _ts = param1;
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         _items = new Vector.<MovieClip>();
      }
      
      public function get number() : Number
      {
         return _number;
      }
      
      public function set number(param1:Number) : void
      {
         var _loc2_:MovieClip = null;
         var _loc6_:int = 0;
         _number = param1;
         var _loc3_:Array = _number.toString().split("");
         clear();
         var _loc5_:Number = 0;
         var _loc4_:int = int(_loc3_.length);
         if(isCenter == true)
         {
            _loc2_ = new _ts();
            _loc5_ = -(_loc4_ - 1) * _loc2_.width / 2;
            _loc2_ = null;
         }
         if(digit > _loc3_.length)
         {
            _loc6_ = 1;
            while(_loc6_ < digit)
            {
               _loc3_.unshift(0);
               _loc6_++;
            }
         }
         _loc4_ = int(_loc3_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = new _ts();
            _loc2_.x = _loc5_;
            _loc2_.gotoAndStop(int(_loc3_[_loc6_]) + 1);
            addChild(_loc2_);
            _items.push(_loc2_);
            _loc5_ += _loc2_.width + _intervel;
            _loc6_++;
         }
      }
      
      public function updateNumber(param1:Number) : void
      {
         number = param1;
      }
      
      protected function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items[_loc2_];
            this.removeChild(_loc1_);
            _loc2_++;
         }
         _items.splice(0,_items.length);
      }
      
      public function get intervel() : Number
      {
         return _intervel;
      }
      
      public function set intervel(param1:Number) : void
      {
         _intervel = param1;
      }
   }
}

