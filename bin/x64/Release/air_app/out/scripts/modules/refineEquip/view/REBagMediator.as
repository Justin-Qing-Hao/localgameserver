package modules.refineEquip.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;

   public class REBagMediator extends EventMediator
   {

      private var viewer:REBagView = new REBagView();

      private var bagType:int;

      public function REBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }

      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_FROM_BAG");
      }

      override protected function buttonHandler(param1:String) : void
      {
      }

      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_STRONG_MEDIATOR","OPEN_MAKE_MEDIATOR","OPEN_WASH_MEDIATOR","OPEN_INLAY_MEDIATOR","OPEN_INHERIT_MEDIATOR","UPDATE_MONEY","TELL_BAG_ITEM"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
               break;
            case "OPEN_STRONG_MEDIATOR":
            case "OPEN_MAKE_MEDIATOR":
            case "OPEN_WASH_MEDIATOR":
            case "OPEN_INHERIT_MEDIATOR":
            case "OPEN_INLAY_MEDIATOR":
               viewer.updateBag(int(param1.getBody()));
               break;
            case "TELL_BAG_ITEM":
               viewer.tellBag(param1.getBody());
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
