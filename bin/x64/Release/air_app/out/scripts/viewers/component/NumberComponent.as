package viewers.component
{
   import com.wdcgame.engine.display.Image;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.wui.components.Component;
   
   public class NumberComponent extends Component
   {
      
      protected var _number:int = 0;
      
      protected var _ts:Vector.<Texture>;
      
      protected var _items:Vector.<Image>;
      
      protected var _intervel:Number = 0;
      
      public function NumberComponent()
      {
         super();
      }
      
      public function setTextures(param1:Vector.<Texture>) : void
      {
         _ts = param1;
      }
      
      override public function Destroy() : void
      {
         onDestroy();
         super.Destroy();
      }
      
      override protected function init() : void
      {
         super.init();
         _items = new Vector.<Image>();
      }
      
      public function get number() : int
      {
         return _number;
      }
      
      public function set number(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Image = null;
         _number = param1;
         var _loc4_:Array = _number.toString().split("");
         clear();
         var _loc5_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = int(_loc4_[_loc6_]);
            _loc3_ = new Image(_ts[_loc2_]);
            _loc3_.smoothing = true;
            _loc3_.x = _loc5_;
            addChild(_loc3_);
            _items.push(_loc3_);
            _loc5_ += _loc3_.width + _intervel;
            _loc6_++;
         }
         rePos(_loc5_);
      }
      
      protected function rePos(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Image = null;
         param1 /= 2;
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items[_loc3_];
            _loc2_.x -= param1;
            _loc3_++;
         }
      }
      
      protected function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Image = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items[_loc2_];
            _loc1_.Destroy();
            _loc2_++;
         }
         _items.splice(0,_items.length);
      }
      
      override protected function onDestroy() : void
      {
         super.onDestroy();
         this._ts = null;
         _items = null;
      }
      
      public function get intervel() : Number
      {
         return _intervel;
      }
      
      public function set intervel(param1:Number) : void
      {
         _intervel = param1;
      }
      
      public function fly() : void
      {
      }
      
      public function flyBao() : void
      {
      }
   }
}

