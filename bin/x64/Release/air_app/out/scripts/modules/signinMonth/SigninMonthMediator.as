package modules.signinMonth
{
   import modules.BasicMediator;
   import modules.signinMonth.model.SigninMonthProxy;
   import modules.signinMonth.view.SMExaltMediator;
   import modules.signinMonth.view.SMRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SigninMonthMediator extends BasicMediator
   {
      
      private var viewer:SigninMonthModule;
      
      private var proxy:SigninMonthProxy;
      
      public function SigninMonthMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SigninMonthModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SigninMonthProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new SMRewardMediator("SM_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SMExaltMediator("SM_EXALT_MEDIATOR",viewComponent,moduleName));
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.resignin(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         var _loc2_:Number = Number(param1.split("btnReward")[1]);
         trace(_loc2_,param1);
         if(!isNaN(_loc2_))
         {
            facade.sendNotification("OPEN_SM_REWARD",_loc2_);
         }
         else
         {
            switch(param1)
            {
               case "btnSignin":
                  proxy.signin({"id":viewer.selectDay});
                  break;
               case "btnResignin":
                  viewer.showResign();
                  break;
               case "btnExalt":
                  facade.sendNotification("OPEN_SM_EXALT",_loc2_);
                  break;
               case "btnShop":
                  proxy.openModule("shop",38);
            }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SIGNIN");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_SIGNIN" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SigninMonthProxy");
         facade.removeMediator("SM_REWARD_MEDIATOR");
         facade.removeMediator("SM_EXALT_MEDIATOR");
      }
   }
}

