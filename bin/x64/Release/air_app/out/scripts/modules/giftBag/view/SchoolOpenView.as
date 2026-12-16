package modules.giftBag.view
{
   import flash.display.MovieClip;
   import localfix.LocalActivityUI;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.giftBag.model.GiftBagProxy;
   import org.moon.event.MoonEvent;
   
   public class SchoolOpenView extends BasicView
   {
      
      private var items:Array = [];
      
      private var webUrls:Array = [];
      
      public function SchoolOpenView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("schoolOpen");
         super.render();
         this.createItem();
         this.setData();
      }
      
      private function setData() : void
      {
         LocalActivityUI.giftInfo(mainPanel);
      }
      
      private function createItem() : void
      {
         LocalActivityUI.initGiftIds();
         var _loc5_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc4_:Object = null;
         var _loc3_:Item = null;
         var _loc2_:Array = GiftBagProxy.ids;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = mainPanel["item_" + _loc5_];
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_[_loc5_],"Activity");
            _loc3_ = new Item(_loc1_,_loc4_);
            _loc3_.newAddEventListener("event-click",onClick);
            items.push(_loc3_);
            _loc5_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function get qq() : String
      {
         return "";
      }
      
      public function get qzone() : String
      {
         return "";
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import localfix.LocalActivityUI;
import models.managers.DateModelManager;
import models.vo.module.ActivityVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var mcBtn:McMoreButton;
   
   private var txtTime:TextField;
   
   private var vo:ActivityVo;
   
   private var shopId:int;
   
   public function Item(param1:MovieClip, param2:Object)
   {
      this.mainPanel = param1;
      this.vo = param2 as ActivityVo;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc4_:int = 0;
      var _loc3_:ItemVo = null;
      this.mcBtn = this.createMcMoreButton("btn");
      this.propMessage = createPropBodyMessage(15,28,4,4,5);
      this.txtTime = this.createTextField(108,3,134,23,"left",16,16777215);
      this.mainPanel.addChild(this.propMessage);
      this.mainPanel.addChild(this.txtTime);
      this.shopId = int(this.vo.childId);
      var _loc2_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      Unify.hide(propMessage.array);
      _loc4_ = 0;
      while(_loc4_ < _loc2_.itemIds.length)
      {
         _loc3_ = new ItemVo(_loc2_.itemIds[_loc4_],_loc2_.itemNums[_loc4_]);
         propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
         propMessage.propBodys[_loc4_].visible = true;
         _loc4_++;
      }
      addPropBodyEvent(propMessage);
      var _loc1_:String = DateModelManager.getIns().getDateFormat(vo.showShelfTime,1,2);
      _loc1_ += "-" + DateModelManager.getIns().getDateFormat(vo.showUnderTime,1,2);
      txtTime.text = _loc1_;
      this.update();
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "index":0,
         "activeId":vo.id
      });
   }
   
   public function update() : void
   {
      LocalActivityUI.giftItem(vo.id,mcBtn,txtTime);
   }
   
   override protected function removeMcBtnEvent(param1:McButton) : void
   {
      param1.removeEvent();
      param1.isButtonModel = false;
      param1.newRemoveEventListener("event-up",onMoonHandler);
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-up",onMoonHandler);
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         removeMcBtnEvent(mcBtn);
         mcBtn.dispose();
         mcBtn = null;
         vo = null;
         txtTime = null;
      }
      super.dispose();
   }
}
