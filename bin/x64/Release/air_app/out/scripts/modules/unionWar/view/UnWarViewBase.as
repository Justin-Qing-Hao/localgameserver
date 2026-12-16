package modules.unionWar.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.media.Sound;
   import flash.text.TextField;
   import org.moon.TextManager;
   import viewers.component.WButton;
   
   public class UnWarViewBase extends Sprite
   {
      
      protected var _deleted:Boolean;
      
      protected var _ass:AssetItem;
      
      public function UnWarViewBase(param1:AssetItem)
      {
         super();
         this._ass = param1;
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
      }
      
      protected function createTextField(param1:int, param2:int, param3:int = 1, param4:int = 1, param5:String = "center", param6:int = 16, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc11_.text = param10;
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      public function getClass(param1:String) : Class
      {
         return _ass.getClass(param1) as Class;
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getSound(param1:String) : Sound
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = getClass(param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      public function getSimpleButton(param1:String) : SimpleButton
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      protected function cleanAsset(param1:Sprite) : void
      {
         var _loc2_:DisplayObject = null;
         if(!param1)
         {
            return;
         }
         while(param1.numChildren > 0)
         {
            _loc2_ = param1.getChildAt(0);
            if(_loc2_ is Bitmap)
            {
               if(Bitmap(_loc2_).bitmapData)
               {
                  Bitmap(_loc2_).bitmapData.dispose();
               }
            }
            if(_loc2_ is WButton)
            {
               WButton(_loc2_).destroy();
            }
            if(_loc2_ is SimpleButton)
            {
               _loc2_.removeEventListener("click",onBtnClick);
            }
            if(_loc2_ is Sprite)
            {
               cleanAsset(_loc2_ as Sprite);
            }
            param1.removeChild(_loc2_);
         }
      }
      
      public function destroy() : void
      {
         SimpleTextLog.getIns().log(this + ".destroy");
         this._deleted = true;
         cleanAsset(this);
         this._ass = null;
         this.removeChildren();
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

