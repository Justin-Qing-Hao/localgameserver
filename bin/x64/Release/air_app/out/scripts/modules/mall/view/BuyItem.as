package modules.mall.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.moon.TextManager;
   import org.moon.sun.McNumberBar;
   
   public class BuyItem extends BuyBasic
   {
      
      private var mcNumberBar:McNumberBar;
      
      public function BuyItem()
      {
         super();
      }
      
      override protected function createBackground() : void
      {
         mainPanel = addMovieClip("buyItem");
         line = mainPanel["line"];
         createMcNumberBar();
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         mcNumberBar.totalPage = 10000;
         var _loc2_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
      }
      
      override protected function updateView() : void
      {
         super.updateView();
         mcNumberBar.reset();
         txtNewPrice.text = moneyType + "：" + vo.consume_count;
         if(vo.originalPrice > 0)
         {
            txtOldPrice.text = String(vo.originalPrice);
            line.visible = true;
         }
         else
         {
            line.visible = false;
            txtOldPrice.text = "";
         }
      }
      
      override protected function createProp() : void
      {
         propMessage = createPropBodyMessage(13,11);
         propBody = propMessage.propBodys[0];
      }
      
      override protected function createText() : void
      {
         txtName = createTextField(78,9,160,23,"left",16,0);
         txtNewPrice = createTextField(78,32,160,23,"left",16,6233605);
         txtOldPrice = createTextField(188,32,160,23,"left",16,6233605);
         txtTime = createTextField(26,84,129,23,"center",16,15553536);
      }
      
      public function hideMcNumberBar() : void
      {
         mcNumberBar.visible = false;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var count:int = mcNumberBar.currentPage;
         if(count < 1 || count > 10000)
         {
            alert(0,"购买数量应为 1—10000 件");
            return;
         }
         if(numLimit > 0)
         {
            this.newDispatchEvent("event-click",{
               "count":count,
               "vo":vo
            });
         }
         else
         {
            alert(146);
         }
      }
   }
}

