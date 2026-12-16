package viewers.component
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class FootBuff extends Sprite
   {
      
      private var t:TextField;
      
      public function FootBuff()
      {
         super();
         t = new TextField();
         var _loc1_:TextFormat = new TextFormat("FZCuYuan-M03S",14,16777215);
         _loc1_.align = "right";
         t.defaultTextFormat = _loc1_;
         t.embedFonts = true;
         t.filters = [new GlowFilter(0,1,2,2,4)];
         t.selectable = false;
         t.width = 40;
         t.height = 16;
         t.y -= 2;
         t.x = -t.width - 1;
         this.mouseEnabled = this.mouseChildren = false;
         this.addChild(t);
      }
      
      public function update(param1:int) : void
      {
         t.text = param1 + "";
      }
      
      public function loadBg(param1:String) : void
      {
         AssetManager.getIns().loadAsset(param1,"pic",this.onloadComplete);
      }
      
      private function onloadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc3_);
         var _loc2_:Bitmap = new Bitmap(_loc3_.bitmap.bitmapData);
         addChildAt(_loc2_,0);
         _loc2_.x -= _loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
      }
      
      public function Destroy() : void
      {
         t.filters = null;
      }
   }
}

