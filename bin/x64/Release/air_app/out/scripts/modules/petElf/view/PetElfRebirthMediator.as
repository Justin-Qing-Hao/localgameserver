package modules.petElf.view
{
   public class PetElfRebirthMediator extends PetElfBasiceMediator
   {
      
      public function PetElfRebirthMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_REBIRTH");
      }
      
      override protected function initView() : void
      {
         viewer = new PetElfRebirthView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.canSend)
         {
            proxy.rebirth(viewer.param);
         }
      }
   }
}

