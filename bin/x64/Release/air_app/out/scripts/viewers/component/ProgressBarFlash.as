package viewers.component
{
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.clearInterval;
   import modules.utils.Unify;
   
   public class ProgressBarFlash extends Sprite
   {
      
      private var _loadingUI:MovieClip;
      
      private var _mcHead:MovieClip;
      
      private var _mcProgressBar:MovieClip;
      
      private var _txtProgress:TextField;
      
      private var _barWidth:Number;
      
      private var _headX:Number;
      
      private var _logo:MovieClip;
      
      private var longnv:Bitmap;
      
      private var _spArr:Array = [];
      
      private var _deleted:Boolean = false;
      
      private var _tuijian:Bitmap;
      
      private var bg:Bitmap;
      
      private var vs:Bitmap;
      
      private var wait:Bitmap;
      
      private var daojishi:TextField = new TextField();
      
      private var daojishiIndex:int;
      
      private var urlloader:URLLoader;
      
      private var loader:Loader;
      
      private var si:int;
      
      private var tipTxt:TextField;
      
      private var _txt_error:TextField;
      
      public function ProgressBarFlash(param1:MovieClip)
      {
         super();
         _loadingUI = param1;
         __loadComplete(null);
         Unify.imageGray(this);
      }
      
      protected function __loadComplete(param1:Event) : void
      {
         addChild(_loadingUI);
         _mcHead = _loadingUI.mc_head;
         _mcProgressBar = _loadingUI.mc_progressBar;
         _txtProgress = _loadingUI.txt_progress;
         _txt_error = _loadingUI.txt_error;
         _barWidth = _mcProgressBar.width;
         _headX = _mcHead.x;
         _mcProgressBar.gotoAndStop(1);
      }
      
      private function createText(param1:String) : void
      {
         if(!tipTxt)
         {
            tipTxt = createTextField(0,0,900,"center",18,15553536);
            _loadingUI.loadingtip.addChild(tipTxt);
         }
         tipTxt.text = param1;
         tipTxt.x = -tipTxt.width / 2;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.multiline = false;
         _loc8_.autoSize = "left";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = "方正粗圆简体";
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
      
      public function updateTip(param1:String) : void
      {
         this.createText(param1);
      }
      
      public function update(param1:Number, param2:String) : void
      {
         var _loc3_:int = 0;
         if(_mcProgressBar)
         {
            _loc3_ = param1 * 100;
            _mcProgressBar.gotoAndStop(_loc3_);
            _mcProgressBar.icon.txt.text = _loc3_ + "%";
         }
         if(_mcHead)
         {
            _mcHead.x = _headX + param1 * _barWidth;
         }
         if(_txtProgress)
         {
            _txtProgress.text = param2;
         }
      }
      
      public function destroy() : void
      {
         this.dispatchEvent(new Event("loadComplete"));
         _deleted = true;
         clearInterval(daojishiIndex);
         clearInterval(this.si);
         while(this.numChildren > 0)
         {
            this.removeChildAt(0);
         }
         if(bg)
         {
            bg.bitmapData.dispose();
         }
         bg = null;
         if(longnv)
         {
            longnv.bitmapData.dispose();
         }
         longnv = null;
         _logo = null;
         _loadingUI = null;
         _mcHead = null;
         _txtProgress = null;
         _mcProgressBar = null;
         this._spArr.length = 0;
         this.parent.removeChild(this);
      }
      
      public function play() : void
      {
         if(_mcHead)
         {
            _mcHead.play();
         }
      }
      
      public function stop() : void
      {
         if(_txtProgress)
         {
            _txtProgress.text = "";
         }
         if(_mcHead)
         {
            _mcHead.stop();
         }
      }
      
      public function hide() : void
      {
         this.visible = false;
      }
      
      public function error(param1:Object) : void
      {
         this.hide();
      }
   }
}

