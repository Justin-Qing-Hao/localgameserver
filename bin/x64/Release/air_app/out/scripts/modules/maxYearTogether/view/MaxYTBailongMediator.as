package modules.maxYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.loginReward.model.LoginRewardProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTBailongMediator extends EventMediator
   {
      
      private var viewer:MaxYTBailongView = new MaxYTBailongView();
      
      private var proxy:LoginRewardProxy;
      
      public function MaxYTBailongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new LoginRewardProxy();
         viewer.getRewardHandler = getRewardHandler;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      protected function getRewardHandler(param1:String = null) : void
      {
         if(param1 == null)
         {
            proxy.getReward({});
         }
         else if(param1 == "other")
         {
            proxy.getRewardOther({});
         }
         else if(param1 == "otherTicket")
         {
            proxy.getRewardOtherTicket({});
         }
         else if(param1 == "otherUser")
         {
            proxy.getRewardOtherUser({});
         }
         else if(param1 == "otherUserTicket")
         {
            proxy.getRewardOtherUserTicket({});
         }
         else if(param1 == "montherDay")
         {
            proxy.getRewardOther({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BAILONG","CLOSE_VIEW","UPDATE_ITEM","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_BAILONG":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

