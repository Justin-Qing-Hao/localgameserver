package modules.union.view.utils
{
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class UnionWhSell extends UnionWhBuy
   {
      
      public function UnionWhSell(param1:String)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         type = "whSell";
         this.mainPanel = this.addMovieClip(type);
      }
      
      override protected function updateTitle() : void
      {
         var _loc1_:int = mcNumberBar.currentPage;
         var _loc2_:String = itemVo.configVo.name;
         var _loc3_:int = vo.sell_count * _loc1_;
         var _loc4_:String = ItemVoManager.getIns().getPropName(vo.itemId);
         txtTitle.text = Unify.tip(827,[_loc1_,_loc2_,_loc3_,_loc4_]);
      }
      
      override protected function initMcNumberBar() : void
      {
         var _loc1_:int = this.itemVo.count;
         mcNumberBar.totalPage = _loc1_;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
      }
   }
}

