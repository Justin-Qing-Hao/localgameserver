package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWTianFuMediator extends EventMediator
   {
      
      private var viewer:PWTianFuView = new PWTianFuView();
      
      private var proxy:PetWarProxy;
      
      public function PWTianFuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWarProxy") as PetWarProxy;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.setTianFuGroup({"tianFuList":param1.data.itemList});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIANFU","UPDATE_PW_FULU","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TIANFU":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_PW_FULU":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

