package modules.petElf.view
{
   import org.moon.event.MoonEvent;
   
   public class PetElfStrongMediator extends PetElfBasiceMediator
   {
      
      public function PetElfStrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
         viewer.newAddEventListener("change",onChange);
         viewer.newAddEventListener("refineStone",onStone);
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_STRONG");
      }
      
      override protected function initView() : void
      {
         viewer = new PetElfStrongView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.canSend)
         {
            proxy.strong(viewer.param);
         }
      }
      
      private function onStone(event:MoonEvent) : void
      {
         this.buttonHandler("refineStone");
      }

      protected function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("OPEN_EVOLVE",param1.data);
      }
   }
}

