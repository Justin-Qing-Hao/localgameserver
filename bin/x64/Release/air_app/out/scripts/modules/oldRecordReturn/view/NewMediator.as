package modules.oldRecordReturn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldRecordReturn.model.OldRecordReturnProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewMediator extends EventMediator
   {
      
      private var viewer:NewView = new NewView();
      
      private var proxy:OldRecordReturnProxy;
      
      public function NewMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("OldRecordReturnProxy") as OldRecordReturnProxy;
         viewer.newAddEventListener("remove",onClick);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.getInviteReward(param1.data);
         }
         else
         {
            proxy.removeOldPlayer(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_copy")
         {
            Unify.copyString(viewer.code);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["newRecord","UPDATE_ALL_OLD","REMOVE_OLD_PLAYER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "newRecord":
               container.addChild(viewer);
               proxy.requestAll({});
               break;
            case "UPDATE_ALL_OLD":
               viewer.updateData(param1.getBody());
               break;
            case "REMOVE_OLD_PLAYER":
               viewer.removeOldPlayer(param1.getBody());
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

