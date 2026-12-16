package modules.cardHouse.view
{
   import com.ywxgame.models.manager.CardHouseManager;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.cardHouse.model.MapItemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MapView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var itemVos:Array;
      
      private var txtMoney:TextField;
      
      public function MapView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mapPanel");
         super.render();
         this.createItem();
         this.setData();
         this.txtMoney = this.createTextField(41,560,153,25,"left",18);
         this.updateMoney();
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
         itemVos = CardHouseManager.getIns().maps;
         _loc1_ = int(itemVos.length);
         this.createNumPageBar(_loc1_,830,556);
      }
      
      public function refreshData() : void
      {
         itemVos = CardHouseManager.getIns().maps;
         updateViewer(recordPage);
         this.updateMoney();
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = "仙魄：" + Unify.fairyMoney;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:MapItemVo = null;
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
import flash.events.MouseEvent;
import modules.cardHouse.model.MapItemVo;
import modules.cardHouse.view.BasicBattle;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicBattle implements IData
{
   
   private var itemVo:MapItemVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      super.initialization();
      this.btnStart.currentPage = 2;
      this.btnStart.buttonmc.y = 160;
      iconContainer.addEventListener("mouseOver",onOver);
   }
   
   private function onOver(param1:MouseEvent) : void
   {
      var _loc6_:int = 0;
      var _loc2_:int = 0;
      var _loc7_:Array = ["藏宝洞"];
      var _loc5_:Array = [16777215];
      var _loc4_:Vector.<int> = itemVo.landformVo.tokenMaxNum;
      _loc6_ = 0;
      while(_loc6_ < _loc4_.length)
      {
         _loc2_ = _loc6_ + 1;
         _loc7_.push("第" + _loc2_ + "波令牌数：" + _loc4_[_loc6_]);
         _loc5_.push(16777215);
         _loc6_++;
      }
      var _loc3_:String = TipsManager.selectColors(_loc7_,_loc5_,true);
      TipsManager.getIns().showSimple(_loc3_,iconContainer);
   }
   
   private function createText() : void
   {
      this.txtName = this.createTextField(54,4,96,23,"center",16,16763904);
      this.txtNumber = TextManager.createTextMultiline(15,135,132,64,16,16777215);
      this.addChild(txtNumber);
   }
   
   public function setData(param1:Object) : void
   {
      itemVo = param1 as MapItemVo;
      var _loc2_:Boolean = false;
      btnStart.buttonmc.visible = true;
      btnRevamp.buttonmc.visible = _loc2_;
      btnRelease.buttonmc.visible = _loc2_;
      txtName.text = itemVo.landformVo.name;
      loadIcon(itemVo.landformVo.resourcesId,"icon1");
      if(itemVo.status == 1)
      {
         removeMcBtnEvent(btnStart);
         btnStart.buttonmc.gotoAndStop(10);
         txtNumber.text = "";
      }
      else
      {
         txtNumber.text = "消耗" + Unify.getMoneyName(itemVo.landformVo.consume_subType) + itemVo.landformVo.consume_count;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = {"landformId":itemVo.landformVo.id};
      var _loc3_:Object = param1.currentTarget;
      if(btnStart === _loc3_)
      {
         this.newDispatchEvent("event-click",_loc2_,"TYPE_BUY_MAP");
      }
   }
   
   override public function dispose() : void
   {
      if(iconContainer)
      {
         iconContainer.removeEventListener("mouseOver",onOver);
      }
      super.dispose();
   }
}
