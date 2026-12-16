package modules.signinReward.model
{
   import com.ywxgame.models.manager.SignInRewardManager;
   import models.proxys.RequestProxy;
   
   public class SigninRewardProxy extends RequestProxy
   {
      
      public static const NAME:String = "SigninRewardProxy";
      
      public function SigninRewardProxy(param1:String = null, param2:Object = null)
      {
         super("SigninRewardProxy",param2);
      }
      
      public function signIn(param1:Object) : void
      {
         sendMessage("scene.activityHandler.calendarSignIn",signInBack,param1);
      }
      
      private function signInBack(param1:Object) : void
      {
         trace(param1);
         SignInRewardManager.getIns().initData(param1.data);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function signInAgain(param1:Object) : void
      {
         sendMessage("scene.activityHandler.calendarReSignIn",signInAgainBack,param1);
      }
      
      public function signInAhead(param1:Object) : void
      {
         sendMessage("scene.activityHandler.calendarAheadSignIn",signInAgainBack,param1);
      }
      
      private function signInAgainBack(param1:Object) : void
      {
         signInBack(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCalendarSignInAccumulativeReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         signInBack(param1);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
   }
}

