package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.TTRManager;
   import com.ywxgame.models.vo.tongtianRiver.TTRHireVo;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TTROriginView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var txtRemain:TextField;
      
      protected var txtTime:TextField;
      
      protected var txtTarget:TextField;
      
      protected var txtReward:TextField;
      
      protected var txtHire:TextField;
      
      protected var total:int = 4;
      
      protected var hireVo:TTRHireVo;
      
      protected var btnEmploye:McMoreButton;
      
      public function TTROriginView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("originPanel");
         super.render();
         this.createTxt();
         this.createItem();
         this.btnEmploye = this.createMcMoreButton("btn_employe");
      }
      
      private function createTxt() : void
      {
         txtRemain = this.createTextField(473,282,162,23,"center",16,9132872);
         txtTime = this.createTextField(379,323,167,27,"left",20);
         txtTarget = this.createTextField(379,351,167,27,"left",20);
         txtReward = this.createTextField(379,380,167,27,"left",20);
         txtHire = this.createTextField(337,422,208,25,"left",18,16771798);
         var _loc1_:TextField = TextManager.createTextMultiline(213,508,512,60,14,10248780);
         _loc1_.htmlText = TextManager.align(Unify.tip(647));
         this.addChild(_loc1_);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 1;
         while(_loc2_ <= total)
         {
            _loc1_ = new Item(this.getMc("item" + _loc2_),_loc2_);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.light.visible = false;
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function get isMaxGood() : Boolean
      {
         return TTRManager.getIns().goodId == total;
      }
      
      override protected function setInitDataUpdate(param1:Object) : void
      {
         var curr:Item;
         var data:Object = param1;
         items.forEach(function(param1:Item, param2:*, param3:*):*
         {
            param1.light.visible = false;
            param1.update();
         });
         items.forEach(function(param1:Item, param2:*, param3:*):*
         {
            if(param1.id == TTRManager.getIns().goodId)
            {
               param1.light.visible = true;
               curr = param1;
            }
         });
         txtRemain.text = "今日剩余刷新次数：" + (TTRManager.getIns().commonVo.tongtianRiverEscortRefreshNum - EveryDaySetting.getIns().tongtianRiverEscortRefreshNum);
         txtTime.text = "护送时间：" + TTRManager.getIns().configShip.escortTime + "分钟";
         txtTarget.text = "护送目标：" + curr.vo.name;
         txtReward.text = "护送奖励：" + curr.vo.moneyNameNum + "," + curr.vo.propNameNum;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = btnEmploye.currentPage;
         if(_loc2_ == 0)
         {
            this.newDispatchEvent("OPEN_TTR_EMPLOYE");
         }
         else
         {
            this.removeHire();
         }
      }
      
      private function removeHire() : void
      {
         btnEmploye.currentPage = 0;
         txtHire.text = "";
         hireVo = null;
      }
      
      public function setHire(param1:Object) : void
      {
         hireVo = param1 as TTRHireVo;
         txtHire.text = hireVo.name;
         btnEmploye.currentPage = 1;
      }
      
      public function get hireData() : Object
      {
         var _loc1_:Object = {};
         if(hireVo)
         {
            _loc1_["hire"] = hireVo.initData;
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TTRManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.TongtianRiverEscortTargetVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TextManager;

class Item extends BasicView
{
   
   public var light:MovieClip;
   
   public var id:int;
   
   public var vo:TongtianRiverEscortTargetVo;
   
   public var btnBuy:SimpleButton;
   
   public function Item(param1:MovieClip, param2:int)
   {
      super();
      this.mainPanel = param1;
      light = this.getMc("light");
      this.id = TTRManager.getIns().goodType + param2;
      this.getMc("ship").gotoAndStop(param2);
      this.btnBuy = this.getBtn("btnBuy");
      this.btnBuy.addEventListener("click",onClick);
      this.setData();
   }
   
   private function setData() : void
   {
      vo = Unify.vo(id,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
      var _loc1_:TextField = this.createTextField(0,82,105,24,"center",17);
      var _loc3_:TextField = TextManager.createTextMultiline(0,105,105,60,14,15553536);
      mainPanel.addChild(_loc1_);
      mainPanel.addChild(_loc3_);
      _loc1_.text = vo.name;
      var _loc2_:String = vo.moneyNameNum + "<br>" + vo.propNameNum;
      _loc3_.htmlText = "<p align=\'center\'>" + _loc2_ + "</p>";
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var currIndex:int;
      var targetIndex:int;
      var currMoney:int;
      var targetMoney:int;
      var money:int;
      var e:MouseEvent = param1;
      var tickets:Array = TTRManager.getIns().commonVo.escortTargetTicket.split(";");
      tickets.unshift(0);
      currIndex = Number(String(TTRManager.getIns().goodId).substr(2));
      targetIndex = Number(String(vo.id).substr(2));
      currMoney = int(tickets[currIndex]);
      targetMoney = int(tickets[targetIndex]);
      money = targetMoney - currMoney;
      if(Unify.checkTicket(money))
      {
         againSure(0,Unify.tip(665,[money,vo.name])).backFunction = function():void
         {
            newDispatchEvent("event-click",{"targetId":targetIndex});
         };
      }
   }
   
   public function update() : void
   {
      this.btnBuy.visible = vo.id > TTRManager.getIns().goodId;
   }
   
   override public function dispose() : void
   {
      if(btnBuy)
      {
         this.btnBuy.removeEventListener("click",onClick);
      }
   }
}
