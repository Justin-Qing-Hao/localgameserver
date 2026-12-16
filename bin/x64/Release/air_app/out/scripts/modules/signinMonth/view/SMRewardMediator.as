package modules.signinMonth.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.signinMonth.model.SigninMonthProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SMRewardMediator extends EventMediator
   {
      
      private var viewer:SMRewardView = new SMRewardView();
      
      private var proxy:SigninMonthProxy;
      
      public function SMRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SigninMonthProxy") as SigninMonthProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnGet")
         {
            proxy.reward(viewer.param);
         }
         else if(param1 == "btnExalt")
         {
            facade.sendNotification("OPEN_SM_EXALT");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SM_REWARD","UPDATE_SIGNIN","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SM_REWARD":
               container.addChild(viewer);
               viewer.update(_loc2_);
               break;
            case "UPDATE_SIGNIN":
               if(viewer.parent)
               {
                  viewer.updateBtn();
               }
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

