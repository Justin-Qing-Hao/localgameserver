package modules.mall.view
{
   import modules.mall.iface.IBuy;
   import modules.mall.utils.MallConst;
   import modules.utils.Unify;
   
   public class MallPt extends MallBasic
   {
      
      public function MallPt()
      {
         super();
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IBuy = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new BuyItem();
            items.push(BuyBasic(_loc1_));
            this.addChild(BuyBasic(_loc1_));
            _loc2_++;
         }
         if(MallConst.isMall)
         {
            Unify.displayRank(items,3,9,9,78,130);
         }
         else
         {
            Unify.displayRank(items,3,9,9,76,150);
         }
      }
   }
}

