package modules.cheerGm.view
{
   import com.ywxgame.models.manager.CheerGmManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.EventMediator;
   import modules.cheerGm.model.CheerGmProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CGMRewardMediator extends EventMediator
   {
      
      private var viewer:CGMRewardView = new CGMRewardView();
      
      private var proxy:CheerGmProxy;
      
      public function CGMRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CheerGmProxy") as CheerGmProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("complete",onComplete);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"npcIndex":CheerGmManager.getIns().currNpc};
         if(param1.data == 0)
         {
            proxy.addFree(_loc2_);
         }
         else
         {
            proxy.addTicket(_loc2_);
         }
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         proxy.getWorld({});
         var _loc2_:TextField = viewer.addText;
         if(_loc2_)
         {
            proxy.playTextEffect(_loc2_,380);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD","UPDATE_PERSON","UPDATE_WORLD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_REWARD":
               container.addChild(viewer);
               break;
            case "UPDATE_PERSON":
               viewer.start(param1.getBody());
               break;
            case "UPDATE_WORLD":
               viewer.updateCount();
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

