package modules.recharge.view
{
   import models.configs.CommonConfig;
   import modules.recharge.iface.IRecharge;
   import modules.recharge.iface.IRechargeFactory;
   
   public class RechargeFactory implements IRechargeFactory
   {
      
      private var product:IRecharge;
      
      public function RechargeFactory()
      {
         super();
      }
      
      public function create(param1:String) : IRecharge
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case "first":
               product = new RechargeFirst();
               break;
            case "total":
               product = new RechargeTotal();
               break;
            case "alone":
               product = new RechargeAlone();
               break;
            case "total5":
               _loc2_ = int(CommonConfig.totalRecharge.split(";").length);
               _loc2_ == 5 ? (product = new RechargeTotal5()) : (product = new RechargeTotal6());
               break;
            case "integral":
               product = new RechargeIntegral();
               break;
            case "rechargeTehui":
               product = new RechargeTehui();
               break;
            case "everyDayRecharge":
               product = new RechargeEveryDay();
               break;
            case "rechargeYuanbao":
               product = new RechargeYuanbao();
               break;
            case "rechargeYuanbao2":
               product = new RechargeYuanbao2();
               break;
            case "rechargeDraw":
               product = new RechargeDraw();
         }
         return product;
      }
   }
}

