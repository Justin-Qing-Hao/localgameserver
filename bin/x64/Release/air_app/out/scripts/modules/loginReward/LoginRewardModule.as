package modules.loginReward
{
   import modules.BasicModule;
   import modules.loginReward.iface.ILogin;
   import modules.loginReward.iface.ILoginFactory;
   import modules.loginReward.view.LoginBasic;
   import modules.loginReward.view.LoginFactory;
   
   public class LoginRewardModule extends BasicModule
   {
      
      private var loginFactor:ILoginFactory;
      
      private var login:ILogin;
      
      public function LoginRewardModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         loginFactor = new LoginFactory();
         login = loginFactor.create(initData.localData);
         this.addChild(loginBasic);
      }
      
      public function get loginBasic() : LoginBasic
      {
         return LoginBasic(login);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

