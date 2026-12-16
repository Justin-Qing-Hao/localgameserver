package modules.signinReward.view
{
   import modules.signinReward.iface.ISignin;
   import modules.signinReward.iface.ISigninFactory;
   
   public class SigninFactory implements ISigninFactory
   {
      
      private var login:ISignin;
      
      public function SigninFactory()
      {
         super();
      }
      
      public function create(param1:String) : ISignin
      {
         switch(param1)
         {
            case "chineseNewYear":
               login = new ChineseNewYear();
               break;
            case "qingMingDay":
               login = new QingMingDay();
               break;
            case "mayDaySign":
               login = new MayDay();
               break;
            case "montherDay":
               login = new MontherDay();
               break;
            case "qixiDay":
               login = new QixiDay();
               break;
            case "loverDayReward":
               login = new LoverDay();
         }
         return login;
      }
   }
}

