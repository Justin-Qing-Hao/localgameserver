package modules.holidayWelfare.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import flash.events.MouseEvent;
   import modules.holidayWelfare.model.HWProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BuyLevelCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:HWProxy;
      
      public function BuyLevelCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         view = new ViewItem();
         this.addChild(view);
         view.btnSure.addEventListener("click",onClick);
         view.btnRecharge.addEventListener("click",onClick);
         view.btnClose.addEventListener("click",onClick);
         proxy = facade.retrieveProxy("HWProxy") as HWProxy;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == view.btnSure)
         {
            if(!Unify.checkTicket(view.money))
            {
               return;
            }
            proxy.buyMoney({"count":view.buyNum});
            view.removeFromParent(true);
         }
         else if(param1.currentTarget == view.btnRecharge)
         {
            Unify.goTopUp();
            return;
         }
         view.removeFromParent(true);
      }
   }
}

import com.ywxgame.models.manager.HWManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.text.TextField;
import models.vo.module.HolidayWelfareVo;
import models.vo.players.ItemVo;
import modules.basic.BasicViewScroll;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McNumberBar;

class ViewItem extends BasicViewScroll
{
   
   public var btnSure:SimpleButton;
   
   public var btnRecharge:SimpleButton;
   
   public var btnClose:SimpleButton;
   
   public var money:int;
   
   protected var total:int;
   
   protected var mcNumberBar:McNumberBar;
   
   protected var currLevel:int;
   
   protected var txtLevel:TextField;
   
   protected var txtMoney:TextField;
   
   public function ViewItem()
   {
      this.moduleName = "holidayWelfare";
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("buyLevelPanel");
      btnSure = this.getBtn("btn_sure");
      btnRecharge = this.getBtn("btn_recharge");
      btnClose = this.getBtn("btn_close");
      txtLevel = this.createTextField(279,172,387,32,"center",24);
      txtMoney = this.createTextField(470,385,130,32,"left",18);
      currLevel = HWManager.getIns().currLevel;
      this.createScroll(638,224,350,129);
      propMessage = this.createPropBodyMessage();
      propMessage.clear();
      this.addItem(propMessage);
      this.createMcNumberBar();
      this.update();
   }
   
   private function createMcNumberBar() : void
   {
      var txt:TextField;
      var numMc:MovieClip;
      var createMcButton:*;
      var max:int;
      if(mainPanel["numMc"])
      {
         createMcButton = function(param1:String, param2:MovieClip):McButton
         {
            var _loc3_:McButton = new McButton();
            _loc3_.buttonmc = param2[param1];
            return _loc3_;
         };
         mcNumberBar = new McNumberBar();
         mcNumberBar.newAddEventListener("change",onChange);
         txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         numMc = mainPanel["numMc"];
         numMc.addChild(txt);
         txt.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
         mcNumberBar.addTextItem(txt);
         max = HWManager.getIns().helpVo.levelMax - currLevel;
         mcNumberBar.totalPage = max;
         mcNumberBar.reset();
      }
   }
   
   protected function onChange(param1:MoonEvent) : void
   {
      update();
   }
   
   protected function update() : void
   {
      var _loc7_:int = 0;
      var _loc5_:int = 0;
      var _loc1_:int = 0;
      var _loc6_:HolidayWelfareVo = null;
      var _loc3_:PropBody = null;
      total = currLevel + mcNumberBar.currentPage;
      this.removePropBodyAll(propMessage);
      propMessage.clear();
      var _loc2_:Array = [];
      var _loc4_:Array = [];
      _loc7_ = currLevel + 1;
      while(_loc7_ <= total)
      {
         _loc5_ = 1;
         while(_loc5_ <= 2)
         {
            _loc1_ = _loc5_ * 1000 + _loc7_;
            if(HWManager.getIns().getHasMoreWelfare(_loc5_))
            {
               _loc6_ = Unify.vo(_loc1_,"HolidayWelfare") as HolidayWelfareVo;
               if(_loc6_.subType != "-1")
               {
                  _loc2_.push(_loc6_.subType);
                  _loc4_.push(_loc6_.count);
               }
            }
            _loc5_++;
         }
         _loc7_++;
      }
      _loc7_ = 0;
      while(_loc7_ < _loc2_.length)
      {
         _loc3_ = propMessage.addPropBody();
         _loc3_.addPropByItemVo(new ItemVo(_loc2_[_loc7_],_loc4_[_loc7_]));
         _loc7_++;
      }
      Unify.displayRank(propMessage.array,5,10,10);
      this.addPropBodyEvent(propMessage);
      scrollBar.updateButtonBar();
      scrollBar.setScorllVisible(_loc2_.length > 8);
      txtLevel.text = Unify.tip(662,[currLevel,total]);
      money = HWManager.getIns().helpVo.holidayMoneyTicket * (total - currLevel);
      txtMoney.text = "消耗点券：" + money;
   }
   
   public function get tips() : String
   {
      return Unify.tip(661,[money,total]);
   }
   
   public function get buyNum() : int
   {
      return total - currLevel;
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         this.removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      if(scrollBar)
      {
         scrollBar.removeFromParent(true);
         scrollBar = null;
      }
      super.dispose();
   }
}
