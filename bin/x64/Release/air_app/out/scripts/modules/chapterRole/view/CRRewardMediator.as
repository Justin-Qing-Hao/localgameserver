package modules.chapterRole.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRRewardMediator extends EventMediator
   {
      
      private var viewer:CRRewardView = new CRRewardView();
      
      private var proxy:CRoleProxy;
      
      public function CRRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGetReward")
         {
            facade.sendNotification("GET_REWARD_CMD");
         }
         else if(param1 == "btnBuyWelfare")
         {
            facade.sendNotification("BUY_WELFARE_CMD");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CRREWARD","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_CRREWARD":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.update();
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

