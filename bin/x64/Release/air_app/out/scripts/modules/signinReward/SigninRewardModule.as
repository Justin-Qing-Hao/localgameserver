package modules.signinReward
{
   import modules.BasicModule;
   import modules.signinReward.iface.ISignin;
   import modules.signinReward.iface.ISigninFactory;
   import modules.signinReward.view.SigninBasic;
   import modules.signinReward.view.SigninFactory;
   
   public class SigninRewardModule extends BasicModule
   {
      
      private var loginFactor:ISigninFactory;
      
      private var login:ISignin;
      
      public function SigninRewardModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         loginFactor = new SigninFactory();
         login = loginFactor.create(initData.localData);
         this.addChild(loginBasic);
      }
      
      public function get loginBasic() : SigninBasic
      {
         return SigninBasic(login);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

