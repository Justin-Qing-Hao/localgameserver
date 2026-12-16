package viewers.component
{
   import com.wdcgame.engine.display.Image;
   
   public class MiaoSaNumber extends BleedNumber
   {
      
      public function MiaoSaNumber(param1:Number)
      {
         super(param1);
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "miaosa";
         super.initAsset(param1);
      }
      
      override public function set number(param1:int) : void
      {
         addChild(new Image(_ts[0]));
      }
   }
}

