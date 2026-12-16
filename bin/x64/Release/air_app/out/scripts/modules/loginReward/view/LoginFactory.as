package modules.loginReward.view
{
   import modules.loginReward.iface.ILogin;
   import modules.loginReward.iface.ILoginFactory;
   
   public class LoginFactory implements ILoginFactory
   {
      
      private var login:ILogin;
      
      public function LoginFactory()
      {
         super();
      }
      
      public function create(param1:String) : ILogin
      {
         switch(param1)
         {
            case "login_seven":
               login = new SevenDayLogin();
               break;
            case "login_seven_fashion":
               login = new SevenDayLoginFashion();
               break;
            case "login_three":
               login = new ThreeDayLogin();
               break;
            case "child_day":
               login = new ChildDayLogin();
               break;
            case "login_five":
               login = new FiveDayLogin();
               break;
            case "eight_day":
               login = new EightDayLogin();
               break;
            case "eight_year":
               login = new EightYearLogin();
               break;
            case "montherDay":
               login = new MontherDayLogin();
               break;
            case "min_year":
               login = new MinYearLogin();
               break;
            case "thank_day":
               login = new ThanksgivingDayLogin();
               break;
            case "newYear":
               login = new NewYearLogin();
               break;
            case "maxYear_1":
            case "maxYear_2":
               login = new MaxYearLogin();
               MaxYearLogin(login).setData(param1);
         }
         return login;
      }
   }
}

