package viewers.component
{
   import com.wdcgame.engine.display.Image;
   import models.managers.NumberManager;
   
   public class NewSanbiNumber extends NewBleedNumber
   {
      
      public function NewSanbiNumber()
      {
         super();
         addChild(new Image(_ts[0]));
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "sb";
         super.initAsset(param1);
      }
      
      override protected function put() : void
      {
         NumberManager.getIns().putSanBiNumber(this);
      }
   }
}

