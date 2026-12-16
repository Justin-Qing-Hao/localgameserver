package viewers.component
{
   import models.managers.NumberManager;
   
   public class NewPlayerBleedNumber extends NewBleedNumber
   {
      
      public function NewPlayerBleedNumber()
      {
         super();
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "playerBleedNumber";
         super.initAsset(param1);
      }
      
      override protected function put() : void
      {
         NumberManager.getIns().putPlayerBleedNumber(this);
      }
   }
}

