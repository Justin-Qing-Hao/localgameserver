package viewers.component
{
   import com.wdcgame.net.AssetManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class BottomIconTip extends Sprite
   {
      
      private var background:Scale9Image;
      
      public function BottomIconTip(param1:Number, param2:Number, param3:String)
      {
         this.mouseEnabled = this.mouseChildren = false;
         super();
         var _loc6_:Number = 0;
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         var _loc7_:Class = AssetManager.getIns().getClass("ui","bottomicontipbg");
         background = new Scale9Image(new _loc7_());
         addChild(background);
         var _loc5_:Number = 16777215;
         var _loc4_:TextField = createTextField(4,4,10,"left",14,_loc5_);
         _loc4_.text = param3;
         _loc4_.multiline = false;
         _loc4_.wordWrap = false;
         _loc4_.x = 4;
         _loc4_.y = 4;
         background.width = 8 + _loc4_.textWidth;
         background.height = _loc4_.textHeight + 8;
         this.addChild(_loc4_);
      }
      
      public static function ShowTip(param1:String, param2:DisplayObject) : void
      {
         var _loc3_:BottomIconTip = new BottomIconTip(-8,-14,param1);
         _loc3_.mouseEnabled = false;
         TipsManager.getIns().showSimpleCustom(_loc3_,param2,"up2");
      }
      
      protected function onRemoveFromState(param1:Event) : void
      {
         this.removeEventListener("removedFromStage",onRemoveFromState);
         if(background)
         {
            background.bitmapData.dispose();
            background = null;
         }
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "left";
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

