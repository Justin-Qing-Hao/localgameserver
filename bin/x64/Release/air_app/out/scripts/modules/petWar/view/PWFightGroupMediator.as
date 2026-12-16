package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWFightGroupMediator extends EventMediator
   {
      
      private var viewer:PWFightGroupView = new PWFightGroupView();
      
      private var proxy:PetWarProxy;
      
      public function PWFightGroupMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWarProxy") as PetWarProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("add",openBag);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.setFightGroup(param1.data,-1);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnSure")
         {
            this.openBag();
         }
      }
      
      protected function openBag(param1:* = null) : void
      {
         if(PetWarProxy.serverData.pet.btlPet.length < 5)
         {
            facade.sendNotification("OPEN_BAG",null,"TYPE_FIGHT");
         }
         else
         {
            viewer.alert(0,"上阵宠物已满");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FIGHT_GROUP","UPDATE_PW_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_FIGHT_GROUP":
               container.addChild(viewer);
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

