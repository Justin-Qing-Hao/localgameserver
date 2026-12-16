package modules.signinMonth.model
{
   import com.ywxgame.models.manager.SigninMonthManager;
   import models.proxys.RequestProxy;
   
   public class SigninMonthProxy extends RequestProxy
   {
      
      public static const NAME:String = "SigninMonthProxy";
      
      public function SigninMonthProxy(param1:String = null, param2:Object = null)
      {
         super("SigninMonthProxy",param2);
      }
      
      public function signin(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getSigninMonthDayReward",signinBack,param1);
      }
      
      private function signinBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         SigninMonthManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_SIGNIN");
      }
      
      public function resignin(param1:Object) : void
      {
         sendMessage("scene.activityHandler.resigninMonthDayReward",resigninBack,param1);
      }
      
      private function resigninBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         SigninMonthManager.getIns().setResigninData(param1);
         facade.sendNotification("UPDATE_SIGNIN");
      }
      
      public function reward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getSigninMonthTotalReward",rewardBack,param1);
      }
      
      private function rewardBack(param1:Object) : void
      {
         this.resigninBack(param1);
      }
      
      public function exalt(param1:Object) : void
      {
         sendMessage("scene.activityHandler.openSigninMonthZhizun",exaltBack,param1);
      }
      
      private function exaltBack(param1:Object) : void
      {
         this.resigninBack(param1);
         facade.sendNotification("CLOSE_VIEW");
      }
   }
}

