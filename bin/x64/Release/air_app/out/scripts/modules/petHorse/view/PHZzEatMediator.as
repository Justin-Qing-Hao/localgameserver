package modules.petHorse.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHZzEatMediator extends PHAbagMediator
   {
      
      public function PHZzEatMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHZzEatView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         PHZzEatView(viewer).clear();
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_change")
         {
            proxy.zzEat2({});
         }
         else if(param1 == "btn_retain")
         {
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         proxy.zzEat1(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_ZZEAT_MEDIATOR");
         list.push("UPDATE_EAT_DATA");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_PH_ZZEAT_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "UPDATE_EAT_DATA":
               PHZzEatView(viewer).update1(param1.getBody());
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

