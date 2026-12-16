package viewers.component
{
   import flash.display.Bitmap;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class WButton extends Sprite
   {
      
      public var data:*;
      
      private var skins:Array;
      
      private var _isOver:Boolean;
      
      public function WButton(param1:Array, param2:Boolean = true)
      {
         var _loc3_:int = 0;
         super();
         this.skins = param1;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            addChild(param1[_loc3_]);
            param1[_loc3_].x = -param1[_loc3_].width / 2;
            param1[_loc3_].y = -param1[_loc3_].height / 2;
            if(!param2)
            {
               param1[_loc3_].x = 0;
               param1[_loc3_].y = 0;
            }
            _loc3_++;
         }
         setV(0);
         this.addEventListener("mouseOver",onMouserOver);
         this.addEventListener("mouseOut",onMouserOut);
         this.addEventListener("mouseDown",onD);
         this.addEventListener("mouseUp",onU);
         buttonMode = true;
      }
      
      protected function onMouserOver(param1:MouseEvent) : void
      {
         setV(1);
         _isOver = true;
      }
      
      protected function onMouserOut(param1:MouseEvent) : void
      {
         setV(0);
         _isOver = false;
      }
      
      protected function onD(param1:MouseEvent) : void
      {
         setV(2);
      }
      
      protected function onU(param1:MouseEvent) : void
      {
         setV(0);
         if(_isOver)
         {
            setV(1);
         }
      }
      
      protected function setV(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.skins.length)
         {
            this.skins[_loc2_].visible = _loc2_ == param1 ? true : false;
            _loc2_++;
         }
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(param1)
         {
            if(this.hasEventListener("mouseOver"))
            {
               return;
            }
            this.addEventListener("mouseOver",onMouserOver);
            this.addEventListener("mouseOut",onMouserOut);
            this.addEventListener("mouseDown",onD);
            this.addEventListener("mouseUp",onU);
            this.buttonMode = true;
         }
         else
         {
            this.removeEventListener("mouseOver",onMouserOver);
            this.removeEventListener("mouseOut",onMouserOut);
            this.removeEventListener("mouseDown",onD);
            this.removeEventListener("mouseUp",onU);
            setV(0);
            this.buttonMode = false;
         }
      }
      
      public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:* = undefined;
         _loc2_ = 0;
         while(_loc2_ < this.skins.length)
         {
            _loc1_ = this.skins[_loc2_];
            if(_loc1_ is Shape)
            {
               _loc1_.graphics.clear();
            }
            if(_loc1_ is Bitmap)
            {
               try
               {
                  Bitmap(_loc1_).bitmapData.dispose();
               }
               catch(error:Error)
               {
               }
            }
            _loc2_++;
         }
         this.skins.length = 0;
         this.removeEventListener("mouseOver",onMouserOver);
         this.removeEventListener("mouseOut",onMouserOut);
         this.removeEventListener("mouseDown",onD);
         this.removeEventListener("mouseUp",onU);
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

