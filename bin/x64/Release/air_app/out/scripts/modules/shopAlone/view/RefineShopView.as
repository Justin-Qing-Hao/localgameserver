package modules.shopAlone.view
{
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class RefineShopView extends BasicShopView
   {
      
      public function RefineShopView(param1:String)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override protected function setView() : void
      {
         txtPrice = createTextField(336,330,115,23,"left",18,16508752);
         txtOldPrice = createTextField(475,330,115,23,"left",18,16775622);
         txtOpenItem = createTextField(263,462,425,23,"center",18,16775622,true,6620676);
         propMessage = this.createPropBodyMessage(435,246,1);
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:Number = Number(param1.id);
         var _loc2_:Number = Number(param1.total);
         vo = Unify.vo(_loc3_,"Shop");
         if(mcNumberBar)
         {
            mcNumberBar.totalPage = _loc2_;
            mcNumberBar.setCurrentPageAndUpdatePage(_loc2_);
         }
         txtOpenItem.text = Unify.tip(1105,[_loc2_,vo.name]);
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(Number(vo.sell_subType),0));
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function updateMoney() : void
      {
         if(txtPrice)
         {
            txtPrice.text = "现价：" + int(vo.consume_count) * mcNumberBar.currentPage + "点券";
            txtOldPrice.text = "原价：" + vo.originalPrice * mcNumberBar.currentPage + "点券";
         }
      }
   }
}

