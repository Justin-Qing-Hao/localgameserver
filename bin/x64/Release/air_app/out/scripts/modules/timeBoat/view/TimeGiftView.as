package modules.timeBoat.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TimeGiftVo;
   import modules.basic.BasicView;
   import modules.shop.model.ShopProxy;
   import modules.timeBoat.model.TimeBoatProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class TimeGiftView extends BasicView
   {
      
      private var txt:TextField;
      
      private var vo:TimeGiftVo;
      
      public function TimeGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Item = null;
         mainPanel = addMovieClip("timeGiftPanel");
         super.render();
         this.createTitleText(284,461,348,"",488);
         txt = TextManager.createTextMultiline(265,165,413,240,18);
         this.addChild(txt);
         _loc3_ = 1;
         while(_loc3_ <= 2)
         {
            _loc1_ = mainPanel["item" + _loc3_];
            _loc2_ = new Item(_loc1_);
            _loc1_["btn"].addEventListener("click",onClick);
            if(_loc3_ == 1)
            {
               _loc2_.txtName.text = "普通寻回";
               _loc2_.txtConsume.text = "寻回消耗：免费";
            }
            else
            {
               _loc2_.txtName.text = "双倍寻回";
               _loc2_.txtConsume.text = "寻回消耗：" + vo.doubleReceiveTicket * count + "点券";
            }
            _loc2_.txtValue.htmlText = ItemVoManager.getIns().getTipReplaces(489,numbers(_loc3_));
            _loc3_++;
         }
         txt.htmlText = ItemVoManager.getIns().getTipReplace(481,day);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = param1.currentTarget.parent;
         var _loc2_:int = int(_loc3_.name.split("item")[1]);
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      private function numbers(param1:int) : Array
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         vo = ItemVoManager.getIns().getConfigVoById(userVo.level,"TimeGift") as TimeGiftVo;
         _loc2_ = vo.count.split(",");
         _loc2_.push(vo.mysteryShopNum);
         var _loc4_:Array = [-1,-1,vo.timeEnergyMax,vo.sweepEnergyMax,vo.mysteryShopNumMax];
         var _loc3_:Array = [-1,-1,Unify.energy,Unify.sweepEnergy,ShopProxy.remainCount];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            var _loc6_:int = _loc5_;
            var _loc7_:Number = _loc2_[_loc6_] * (count * param1);
            _loc2_[_loc6_] = _loc7_;
            if(param1 == 1)
            {
               _loc2_[_loc5_] = setMax(_loc2_[_loc5_],_loc3_[_loc5_],_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function setMax(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = param1;
         if(param3 > 0)
         {
            _loc4_ = param1 + param2;
            if(_loc4_ > param3)
            {
               _loc5_ = param3 - param2;
               _loc5_ = _loc5_ < 0 ? 0 : _loc5_;
            }
            else
            {
               _loc5_ = param1;
            }
         }
         return _loc5_;
      }
      
      private function get count() : int
      {
         return day > CommonConfig.offlineTimeMax ? CommonConfig.offlineTimeMax : day;
      }
      
      public function get day() : int
      {
         return TimeBoatProxy.energyOfflineDay;
      }
      
      public function get tips() : String
      {
         var _loc1_:int = count;
         _loc1_ *= vo.doubleReceiveTicket;
         return ItemVoManager.getIns().getTipReplace(482,_loc1_);
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import modules.basic.BasicView;
import org.moon.TextManager;

class Item extends BasicView
{
   
   public var txtName:TextField;
   
   public var txtValue:TextField;
   
   public var txtConsume:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.txtName = this.createTextField(62,0,78,26,"center",18,0);
      this.txtValue = TextManager.createTextMultiline(10,0,190,170,18,15553536);
      this.txtConsume = this.createTextField(12,163,134,26,"left",18,6233605);
      this.mainPanel.addChild(this.txtName);
      this.mainPanel.addChild(this.txtValue);
      this.mainPanel.addChild(this.txtConsume);
   }
}
