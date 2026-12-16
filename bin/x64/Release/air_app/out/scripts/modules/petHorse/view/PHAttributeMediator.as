package modules.petHorse.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHAttributeMediator extends PHAbagMediator
   {
      
      public function PHAttributeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHAttributeView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("BAG_EXTEND",onBagExtend);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btnPetElf":
               proxy.openModule("petElf");
               break;
            case "btnReset":
               facade.sendNotification("OPEN_PH_ZZEAT_MEDIATOR");
         }
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         proxy.bagExtend(param1.data);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         super.onSendMessage(param1);
         data = param1.data;
         if(data.type == 1)
         {
            proxy.equipPuton(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_ATTRIBUTE_MEDIATOR");
         list.push("UPDATE_BAG");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  if(param1.getType() == "bagExtend")
                  {
                     PHAttributeView(viewer).updatePetElf();
                     return;
                  }
                  if(param1.getType() == "CMD_PUT_ON_ITEM" || param1.getType() == "CMD_PUT_DOWN_ITEM")
                  {
                     PHAttributeView(viewer).updatePetElf();
                  }
                  playEffect(param1.getBody());
               }
               break;
            case "UPDATE_BAG":
               if(viewer.parent)
               {
                  PHAttributeView(viewer).updatePetElf();
               }
         }
      }
      
      private function playEffect(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("part"))
         {
            proxy.playEffect("petHorse",param1.part);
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

