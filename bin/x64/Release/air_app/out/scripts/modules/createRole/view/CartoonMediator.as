package modules.createRole.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CartoonMediator extends EventMediator
   {
      
      private var viewer:CartoonView = new CartoonView();
      
      private var data:Object;
      
      public function CartoonMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",enterNewCopy);
      }
      
      private function enterNewCopy(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_CREATE_NEW_PLAY_COMPLETE",data);
         facade.sendNotification("CMD_WANT_GO_WHERE",null,"battle");
         facade.sendNotification("CLOSE_MODULE");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CARTOON_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_CARTOON_MEDIATOR" === _loc2_)
         {
            data = param1.getBody();
            viewer.setData(data);
            container.addChild(viewer);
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

