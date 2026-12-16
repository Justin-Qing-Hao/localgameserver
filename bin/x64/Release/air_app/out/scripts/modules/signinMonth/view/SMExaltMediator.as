package modules.signinMonth.view
{
   import com.ywxgame.models.manager.SigninMonthManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.signinMonth.model.SigninMonthProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SMExaltMediator extends EventMediator
   {
      
      private var viewer:SMExaltView = new SMExaltView();
      
      private var proxy:SigninMonthProxy;
      
      public function SMExaltMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SigninMonthProxy") as SigninMonthProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btnBuy")
         {
            proxy.againSure(0,SigninMonthManager.getIns().helpVo.tips2).backFunction = function():void
            {
               proxy.exalt({"id":SigninMonthManager.getIns().helpVo.id});
            };
         }
         else if(btnName == "btnRecharge")
         {
            Unify.goTopUp();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SM_EXALT","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SM_EXALT":
               container.addChild(viewer);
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

