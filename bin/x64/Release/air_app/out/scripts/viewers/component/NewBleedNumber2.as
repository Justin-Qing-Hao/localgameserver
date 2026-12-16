package viewers.component
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   import com.wdcgame.engine.display.Image;
   import com.wdcgame.engine.textures.Texture;
   import flash.display.Sprite;
   import models.managers.ModelManager;
   import models.managers.NumberManager;
   
   public class NewBleedNumber2 extends Sprite
   {
      
      protected var _items:Vector.<Image> = new Vector.<Image>();
      
      protected var _ts:Vector.<Texture>;
      
      private var _number:Number;
      
      private var _intervel:int = -2;
      
      private var _tween:TweenMax;
      
      private var _deleted:Boolean;
      
      public function NewBleedNumber2()
      {
         super();
         initAsset("bleedNumber2");
      }
      
      protected function initAsset(param1:String) : void
      {
         this._ts = ModelManager.getMission2Textures(param1);
      }
      
      public function init() : void
      {
         this._deleted = false;
         this.x = this.y = 0;
         this.alpha = 1;
         this.scaleX = this.scaleY = 1;
      }
      
      public function setNum(param1:int) : void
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
            if(_items.length > _loc6_)
            {
               _loc3_ = this._items[_loc6_];
               _loc3_.visible = true;
               _loc3_.setTexture(_ts[_loc2_]);
            }
            else
            {
               _loc3_ = new Image(_ts[_loc2_]);
               _loc3_.smoothing = true;
               _items.push(_loc3_);
               addChild(_loc3_);
            }
            _loc3_.x = _loc5_;
            _loc5_ += _loc3_.width + _intervel;
            _loc6_++;
         }
         rePos(_loc5_);
      }
      
      protected function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Image = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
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
      
      public function fly() : void
      {
         var _loc1_:Number = 1;
         var _loc2_:TweenMax = TweenMax.to(this,0.6,{
            "x":this.x - 20 + 20,
            "y":this.y - 100 + 40,
            "alpha":0.2,
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "delay":0.3,
            "onComplete":Destroy,
            "ease":Quad.easeOut
         });
         this.scaleX = this.scaleY = 0.8;
         _loc1_ = 1;
         _tween = TweenMax.to(this,0.2,{
            "x":this.x - 20,
            "y":this.y - 100,
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "ease":Quad.easeOut
         });
      }
      
      public function flyBao() : void
      {
         var _loc2_:TweenMax = null;
         var _loc1_:Number = 1.2;
         _loc2_ = TweenMax.to(this,0.4,{
            "x":this.x - 20 + 10,
            "y":this.y - 100 + 40,
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "delay":0.3,
            "ease":Quad.easeOut
         });
         _loc1_ = 1;
         _loc2_ = TweenMax.to(this,0.3,{
            "alpha":0.2,
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "delay":0.7,
            "onComplete":Destroy,
            "ease":Quad.easeOut
         });
         this.scaleX = this.scaleY = 0.8;
         _loc1_ = 1;
         _tween = TweenMax.to(this,0.2,{
            "x":this.x - 20,
            "y":this.y - 100,
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "ease":Quad.easeOut
         });
      }
      
      public function Destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _deleted = true;
         onDestroy();
      }
      
      protected function onDestroy() : void
      {
         BleedNumber.Count--;
         this.put();
      }
      
      protected function put() : void
      {
         NumberManager.getIns().putNumber2(this);
      }
      
      public function Clear() : void
      {
         if(_deleted)
         {
            return;
         }
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _deleted = true;
      }
   }
}

