package modules.cbw
{
   import com.wdcgame.bitmap.BitmapManager;
   import com.wdcgame.engine.textures.Texture;
   import flash.display.BitmapData;
   import viewers.component.IconBase;
   
   public class CardIconView extends IconBase
   {
      
      public function CardIconView(param1:String, param2:Function = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function onGetTexture(param1:Texture) : void
      {
         var _loc2_:BitmapData = param1.bd;
         param1.bd = BitmapManager.resampleBitmapData(_loc2_,0.48);
         super.onGetTexture(param1);
      }
      
      override public function Destroy() : void
      {
         if(this.bitmapData)
         {
            this.bitmapData.dispose();
         }
         super.Destroy();
      }
   }
}

