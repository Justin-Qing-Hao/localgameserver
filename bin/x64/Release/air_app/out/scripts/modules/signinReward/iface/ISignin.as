package modules.signinReward.iface
{
   public interface ISignin
   {
      
      function callClose() : void;
      
      function callGetReward(param1:Object) : void;
      
      function callSignIn(param1:Object) : void;
      
      function callGoShop() : void;
      
      function update() : void;
   }
}

