package modules.recharge
{
   import modules.BasicModule;
   import modules.recharge.iface.IRecharge;
   import modules.recharge.iface.IRechargeFactory;
   import modules.recharge.view.RechargeBasic;
   import modules.recharge.view.RechargeFactory;
   
   public class RechargeModule extends BasicModule
   {
      
      private var rechargeFactor:IRechargeFactory;
      
      private var recharge:IRecharge;
      
      public function RechargeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      public function get loginBasic() : RechargeBasic
      {
         return RechargeBasic(recharge);
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         rechargeFactor = new RechargeFactory();
         recharge = rechargeFactor.create(initData.localData);
         this.addChild(loginBasic);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

