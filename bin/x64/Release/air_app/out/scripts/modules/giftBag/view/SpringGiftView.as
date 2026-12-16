package modules.giftBag.view
{
   import models.vo.module.ActivityVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.giftBag.model.GiftBagProxy;
   import modules.utils.Unify;
   
   public class SpringGiftView extends BasicView
   {
      
      public function SpringGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("springGift");
         this.hide("icon");
         super.render();
         this.setData();
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         this.createTitleText(326,516,263,"",776);
         var _loc4_:ActivityVo = Unify.vo(GiftBagProxy.springGiftId,"Activity") as ActivityVo;
         var _loc2_:RewardVo = Unify.vo(_loc4_.rewardId,"Reward") as RewardVo;
         var _loc1_:int = int(_loc2_.itemIds.length);
         this.propMessage = this.createPropBodyMessage(185,361,_loc1_,_loc1_,15);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            this.propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc2_.itemIds[_loc3_],_loc2_.itemNums[_loc3_]));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         this.hide("btnGet");
         this.show("icon");
      }
   }
}

