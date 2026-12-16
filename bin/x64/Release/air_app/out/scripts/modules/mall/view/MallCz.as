package modules.mall.view
{
   import modules.mall.iface.IBuy;
   import modules.utils.Unify;
   
   public class MallCz extends MallBasic
   {
      
      public function MallCz()
      {
         super();
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IBuy = null;
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new BuyItemCz();
            items.push(BuyBasic(_loc1_));
            this.addChild(BuyBasic(_loc1_));
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,20,0,92,129);
      }
   }
}

