package viewers.component
{
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.moon.TextManager;
   import org.moon.utils.Scale9Image;
   
   public class MultiplayerTip extends Component
   {
      
      private var _mc:MovieClip;
      
      private var backfunc:Function;
      
      public function MultiplayerTip(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:Function = null)
      {
         this.backfunc = param4;
         super(param1,param2,param3);
      }
      
      public function get mc() : MovieClip
      {
         return _mc;
      }
      
      override protected function init() : void
      {
         super.init();
         var _loc1_:Class = AssetManager.getIns().getClass("ui","mc_multiplayertip1");
         _mc = new _loc1_();
         addChild(_mc);
         var _loc3_:Class = AssetManager.getIns().getClass("ui","multiplayererrortis");
         var _loc2_:Scale9Image = new Scale9Image(new _loc3_());
         _mc.addChildAt(_loc2_,1);
         _loc2_.width = 300;
         _loc2_.height = 150;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _mc.addEventListener("click",this.backfunc);
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:TextField = createTextField(-214,-42,429,"center",18,6233605);
         _loc2_.text = param1;
         addChild(_loc2_);
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "none";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

