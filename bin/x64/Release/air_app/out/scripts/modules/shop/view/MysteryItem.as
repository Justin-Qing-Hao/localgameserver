package modules.shop.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.vo.module.MysteryShopVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MysteryItem extends ShopItem
   {
      
      protected var mcBuyBtn:McButton;
      
      protected var bg:MovieClip;
      
      public function MysteryItem()
      {
         super("shop");
      }
      
      override protected function initialization() : void
      {
         tipType = "mall";
         mainPanel = getMovieClip("mysteryItem");
         bg = mainPanel.bg;
         this.addChild(mainPanel);
         txtName = createTextField(16,53,115,26,"center",18);
         txtPrice = createTextField(8,232,128,26,"center",18);
         mcBuyBtn = createMcButton("btnBuy");
         propMessage = createPropBodyMessage(44,134,1);
         mainPanel.addChildAt(propMessage,1);
         propBody = propMessage.propBodys[0];
      }
      
      public function showBack() : void
      {
         Unify.hide(txtName,txtPrice,mcBuyBtn.buttonmc,propBody);
         bg.gotoAndStop(2);
      }
      
      public function showFront() : void
      {
         Unify.show(txtName,txtPrice,mcBuyBtn.buttonmc,propBody);
         bg.gotoAndStop(1);
      }
      
      public function open() : void
      {
         bg.addEventListener("enterFrame",onLoop);
      }
      
      private function onLoop(param1:Event) : void
      {
         bg.scaleX -= 0.1;
         if(bg.scaleX <= -1)
         {
            bg.removeEventListener("enterFrame",onLoop);
            bg.scaleX = 1;
            showFront();
            this.newDispatchEvent("complete");
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(ConsumeManager.getIns().checkNodeEnough(vo))
         {
            this.newDispatchEvent("event-click",{"stallNum":MysteryShopVo(vo).stallNum});
         }
         else if(vo.consume_type == "coin")
         {
            if(vo.consume_subType == "spirit")
            {
               CreateComponent.createAutoWarnBar("灵魂不足");
            }
         }
         else if(vo.consume_type == "item")
         {
            CreateComponent.createAutoWarnBar("道具不足");
         }
      }
      
      override public function setData(param1:Object) : void
      {
         vo = param1 as MysteryShopVo;
         txtName.text = vo.name;
         removePropBodyAll(propMessage);
         switch(vo.consume_type)
         {
            case "coin":
               setMoney();
               break;
            case "item":
               setItem();
         }
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.setItemIdNum(int(vo.sell_subType),int(vo.sell_count));
         checkIsFasion(vo.sell_type,_loc2_);
         propBody.addPropByItemVo(_loc2_);
         addPropBodyEvent(propMessage);
      }
      
      override protected function setMoney() : void
      {
         var _loc1_:String = vo.consume_subType;
         if("spirit" === _loc1_)
         {
            txtPrice.text = "灵魂：" + vo.consume_count;
         }
      }
      
      override public function dispose() : void
      {
         vo = null;
         data = null;
      }
   }
}

