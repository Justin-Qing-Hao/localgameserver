package viewers.component
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   import com.wdcgame.engine.textures.Texture;
   import models.managers.ModelManager;
   
   public class BleedNumber extends NumberComponent
   {
      
      public static var Count:int;
      
      private var _tween:TweenMax;
      
      private var isAdd:Boolean;
      
      private var isRole:Boolean;
      
      public function BleedNumber(param1:Number)
      {
         this.isRole = isRole;
         this.isAdd = isAdd;
         _number = param1;
         super();
         this.intervel = -2;
         this.cacheAsBitmap = true;
         this.mouseChildren = this.mouseEnabled = false;
         number = _number;
      }
      
      override protected function init() : void
      {
         super.init();
         initAsset("bleedNumber");
      }
      
      protected function initAsset(param1:String) : void
      {
         var _loc2_:Vector.<Texture> = ModelManager.getMission2Textures(param1);
         setTextures(_loc2_);
      }
      
      override public function fly() : void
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
      
      override public function flyBao() : void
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
      
      override protected function onDestroy() : void
      {
         super.onDestroy();
         Count = Count - 1;
      }
   }
}

