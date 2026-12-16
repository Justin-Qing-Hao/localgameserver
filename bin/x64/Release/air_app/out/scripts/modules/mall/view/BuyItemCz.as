package modules.mall.view
{
   public class BuyItemCz extends BuyBasic
   {
      
      public function BuyItemCz()
      {
         super();
      }
      
      override protected function createProp() : void
      {
         propMessage = createPropBodyMessage(91,45);
      }
      
      override protected function createText() : void
      {
         txtName = createTextField(33,144,176,28,"center",20,0);
         txtOldPrice = createTextField(12,180,220,23,"center",16,6233605);
         txtNewPrice = createTextField(15,208,220,28,"center",20,15553536);
         txtTime = createTextField(24,274,195,26,"center",18,6233605);
      }
      
      override protected function updateView() : void
      {
         super.updateView();
         txtNewPrice.text = "现价：" + vo.consume_count + moneyType;
         txtOldPrice.text = "原价：" + vo.originalPrice + moneyType;
      }
      
      override protected function createBackground() : void
      {
         mainPanel = addMovieClip("buyItemCz");
         line = mainPanel["line"];
      }
   }
}

