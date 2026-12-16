package viewers.component
{
   import models.managers.NumberManager;
   
   public class NewAddHpNumber extends NewBleedNumber
   {
      
      public function NewAddHpNumber()
      {
         super();
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "bleedNumberAdd";
         super.initAsset(param1);
      }
      
      override protected function put() : void
      {
         NumberManager.getIns().putAddHpNumber(this);
      }
   }
}

