package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWBagMediator extends EventMediator
   {
      
      private var viewer:PWBagView = new PWBagView();
      
      private var proxy:PetWarProxy;
      
      public function PWBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWarProxy") as PetWarProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = Number(param1.data);
         if(viewer.getType() == "TYPE_FIGHT")
         {
            viewer.removeFromParent();
            proxy.setFightGroup(_loc2_);
         }
         else
         {
            facade.sendNotification("OPEN_SELECT",_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BAG","UPDATE_PW_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BAG":
               container.addChild(viewer);
               viewer.setType(param1.getType());
               break;
            case "UPDATE_PW_DATA":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

