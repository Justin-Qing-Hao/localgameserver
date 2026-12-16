package modules.pvpMatch.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvpMatch.model.PvpMatchProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PvpWaitMediator extends EventMediator
   {
      
      private var viewer:PvpWaitView = new PvpWaitView();
      
      private var proxy:PvpMatchProxy;
      
      public function PvpWaitMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PvpMatchProxy") as PvpMatchProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            proxy.matchStart({});
            facade.sendNotification("PVP_MATCH_START");
         }
         else
         {
            proxy.matchCancel({});
            facade.sendNotification("PVP_MATCH_CANCEL");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            proxy.matchCancel({});
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_log")
         {
            facade.sendNotification("OPEN_PVP_LOG");
         }
         else if(param1 == "btn_rank")
         {
            facade.sendNotification("OPEN_PVP_RANK");
         }
         else if(param1 == "btn_reward")
         {
            facade.sendNotification("OPEN_PVP_REWARD");
         }
         else if(param1 == "btn_reward_season")
         {
            facade.sendNotification("OPEN_PVP_REWARD_SEASON");
         }
         else if(param1 == "btn_ajsz")
         {
            facade.sendNotification("CMD_CREATE_MODULE","ds_keyboard","keyboardSet");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_WAIT","PVP_TIME_START","PVP_TIME_CANCEL","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_WAIT":
               container.addChild(viewer);
               break;
            case "PVP_TIME_START":
               viewer.initButton(1);
               viewer.startTime();
               break;
            case "PVP_TIME_CANCEL":
               viewer.initButton(0);
               viewer.cancelTime();
               break;
            case "CLOSE_VIEW":
               viewer.cancelTime();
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

