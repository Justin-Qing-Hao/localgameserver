package modules.secondPassword.model
{
   import com.ywxgame.models.manager.SecondPasswordManager;
   import models.proxys.RequestProxy;
   
   public class SPProxy extends RequestProxy
   {
      
      public static const NAME:String = "SPProxy";
      
      public var passwordData:Object;
      
      public function SPProxy(param1:String = null, param2:Object = null)
      {
         super("SPProxy",param2);
      }
      
      private function updateBackFuntion(param1:int, param2:String, param3:Object) : void
      {
         this.alert(param1,param2);
         SecondPasswordManager.getIns().initData(param3);
         facade.sendNotification("close password main");
      }
      
      public function createPassword(param1:Object) : void
      {
         passwordData = param1;
         sendMessage("scene.userHandler.create2ndPwd",createPasswordBack,param1);
      }
      
      private function createPasswordBack(param1:Object) : void
      {
         facade.sendNotification("CMD_SAVE_PASSWORD",passwordData);
         this.updateBackFuntion(0,"二级密码创建成功",param1);
      }
      
      public function deletePassword(param1:Object) : void
      {
         sendMessage("scene.userHandler.reset2ndPwd",deletePasswordBack,param1);
      }
      
      private function deletePasswordBack(param1:Object) : void
      {
         this.updateBackFuntion(0,"二级密码删除成功",param1);
      }
      
      public function changePassword(param1:Object) : void
      {
         sendMessage("scene.userHandler.change2ndPwd",changePasswordBack,param1);
      }
      
      private function changePasswordBack(param1:Object) : void
      {
         this.updateBackFuntion(0,"二级密码修改成功",param1);
      }
      
      public function timeRest(param1:Object) : void
      {
         sendMessage("scene.userHandler.forceReset2ndPwd",timeRestBack,param1);
      }
      
      private function timeRestBack(param1:Object) : void
      {
         this.updateBackFuntion(0,"二级密码开始倒计时重置申请",param1);
      }
      
      public function deleteResetPassword(param1:Object) : void
      {
         sendMessage("scene.userHandler.cancelReset2ndPwdCD",deleteResetPasswordBack,param1);
      }
      
      private function deleteResetPasswordBack(param1:Object) : void
      {
         this.updateBackFuntion(0,"二级密码撤回重置申请",param1);
      }
      
      public function questionRest(param1:Object) : void
      {
         sendMessage("scene.userHandler.reset2ndPwd",questionRestBack,param1);
      }
      
      private function questionRestBack(param1:Object) : void
      {
         this.updateBackFuntion(0,"二级密码重置成功",param1);
      }
   }
}

