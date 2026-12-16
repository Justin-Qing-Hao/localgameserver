package modules.cardHouse.view
{
   import com.ywxgame.models.manager.CardHouseManager;
   import modules.basic.BasicViewNumPage;
   import modules.cardHouse.model.BattleItemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MyBattleView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var itemVos:Array;
      
      public function MyBattleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("battlePanel");
         super.render();
         this.createItem();
         this.setData();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,5,0,55,115);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      protected function setData() : void
      {
         var _loc1_:int = 0;
         itemVos = CardHouseManager.getIns().battles;
         _loc1_ = int(itemVos.length);
         this.createNumPageBar(_loc1_,830,556);
      }
      
      public function refreshData() : void
      {
         itemVos = CardHouseManager.getIns().battles;
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:BattleItemVo = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + onePageNum * param1;
            _loc3_ = itemVos[_loc4_];
            if(_loc3_)
            {
               _loc2_ = items[_loc5_];
               _loc2_.setData(_loc3_);
               _loc2_.visible = true;
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import modules.cardHouse.model.BattleItemVo;
import modules.cardHouse.view.BasicBattle;
import modules.utils.Unify;
import org.moon.event.MoonEvent;

class Item extends BasicBattle implements IData
{
   
   private var itemVo:BattleItemVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   public function setData(param1:Object) : void
   {
      itemVo = param1 as BattleItemVo;
      var _loc2_:Boolean = itemVo.status == 2;
      btnStart.buttonmc.visible = !_loc2_;
      iconContainer.visible = _loc2_;
      btnRevamp.buttonmc.visible = _loc2_;
      btnRelease.buttonmc.visible = _loc2_;
      this.star.visible = false;
      if(_loc2_)
      {
         this.battleBg.gotoAndStop(1);
         txtNumber.y = 109;
         this.star.visible = true;
         this.star.gotoAndStop(itemVo.defensiveLevel);
         if(itemVo.defensiveLevel > 5)
         {
            this.star.gotoAndStop(1);
            this.txtStart.text = "x" + itemVo.defensiveLevel;
         }
         else
         {
            this.star.gotoAndStop(itemVo.defensiveLevel);
            this.txtStart.text = "";
         }
         this.txtName.text = itemVo.userdata.name;
         txtNumber.x = 50;
         txtNumber.y = 135;
         txtNumber.text = "守备强度：" + itemVo.defensive;
         loadIcon(itemVo.getMapResourceId(),"icon1");
      }
      else
      {
         this.battleBg.gotoAndStop(2);
         btnStart.currentPage = itemVo.status;
         if(itemVo.status == 0)
         {
            txtNumber.y = 180;
            txtNumber.text = "消耗" + Unify.getMoneyName(itemVo.landformBoothVo.consume_subType) + itemVo.landformBoothVo.consume_count;
         }
         else
         {
            txtNumber.text = "";
         }
      }
      this.star.visible = false;
      this.txtStart.text = "";
      if(this.itemVo.status != 2)
      {
         this.txtName.text = "我的关卡";
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = {"boothId":itemVo.landformBoothVo.id};
      var _loc3_:Object = {
         "landformId":itemVo.mapId,
         "boothId":_loc2_.boothId,
         "userdata":itemVo.userdata
      };
      switch(param1.currentTarget)
      {
         case btnStart:
            if(btnStart.currentPage == 0)
            {
               this.newDispatchEvent("event-click",_loc2_,"TYPE_BUY_BOOTH");
            }
            else
            {
               this.newDispatchEvent("event-click",_loc3_,"TYPE_CREATE");
            }
            break;
         case btnRevamp:
            this.newDispatchEvent("event-click",_loc3_,"TYPE_REVAMP");
            break;
         case btnRelease:
            this.release(_loc2_);
      }
   }
   
   protected function release(param1:Object) : void
   {
      var data:Object;
      var publishInfo:Object;
      var publishTime:Number;
      var rewardTime:Number;
      var now:Number;
      var hour:Number;
      var sendMessage:*;
      this.newDispatchEvent("event-click",param1,"TYPE_RELEASE");
   }
}
