package modules.petElf.view
{
   public class PetElfFreeMediator extends PetElfBasiceMediator
   {
      
      public function PetElfFreeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_FREE");
      }
      
      override protected function initView() : void
      {
         viewer = new PetElfFreeView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.canSend)
         {
            proxy.free(viewer.param);
         }
      }
   }
}

