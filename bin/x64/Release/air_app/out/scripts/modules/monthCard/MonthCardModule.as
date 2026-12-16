package modules.monthCard
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localmonthcard.MonthCardBridge;
   import models.vo.module.MonthCardVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MonthCardModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var configDatas:Array;
      
      private var getIcon:MovieClip;
      
      private var txtToday:TextField;
      
      private var txtTicket:TextField;
      
      private var txtYuanbao:TextField;
      
      private var txtTips:TextField;
      
      private var btnHelp:SimpleButton;
      
      private var btnGet:SimpleButton;
      
      private var tabbar:McTabBar;
      
      public function MonthCardModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         getIcon = mainPanel["getIcon"];
         getIcon.visible = false;
         this.createItem();
         this.txtToday = this.createTextField(372,138,321,27,"left",20,16777062);
         this.txtTicket = this.createTextField(367,485,132,27,"left",18,16777062);
         this.txtYuanbao = this.createTextField(367,515,132,27,"left",18,16777062);
         txtTips = this.createTitleText(400,549,163,"",696,"center",16,16777215);
         btnGet = getBtn("btn_get");
         btnHelp = getBtn("btn_help");
         btnHelp.addEventListener("mouseOver",onMOver);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         this.update();
         MonthCardBridge.panel(this.mainPanel,this.txtTips);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.initConfigData();
         this.updateItem();
         this.update();
      }
      
      private function initConfigData() : void
      {
         this.configDatas = MonthCardBridge.configs();
      }
      
      private function onMOver(param1:MouseEvent) : void
      {
         MonthCardBridge.help(param1.currentTarget as DisplayObject);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 2;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(mainPanel["item" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function updateItem() : void
      {
         var _loc1_:int = int(configDatas.length);
         this.createNumPageBar(_loc1_,698,448);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            _loc2_ = items[_loc4_];
            _loc2_.getMainPanel().visible = false;
            if(_loc3_ < configDatas.length)
            {
               _loc2_.getMainPanel().visible = true;
               _loc2_.setData(configDatas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Item = null;
         var _loc6_:MonthCardVo = null;
         var _loc4_:Object = JudgmentManager.getIns().checkYuanbaoData();
         var _loc5_:int = int(_loc4_.canCount);
         var _loc8_:int = int(_loc4_.getCount);
         if(_loc5_ == 0)
         {
            buttonIsGray(btnGet,true);
            getIcon.visible = false;
            this.txtToday.text = "今日可领取的元宝：0";
         }
         else
         {
            buttonIsGray(btnGet,false);
            _loc1_ = _loc5_ - _loc8_;
            if(_loc1_ > 0)
            {
               btnGet.visible = true;
               getIcon.visible = false;
               this.txtToday.text = "今日可领取的元宝：" + _loc1_;
            }
            else
            {
               btnGet.visible = false;
               getIcon.visible = true;
               this.txtToday.text = "今日已领取的元宝：" + _loc5_;
            }
         }
         this.txtTicket.text = "点券：" + Unify.ticket;
         this.txtYuanbao.text = "元宝：" + Unify.yuanbao;
         _loc7_ = 0;
         while(_loc7_ < items.length)
         {
            _loc2_ = items[_loc7_];
            _loc2_.update();
            _loc7_++;
         }
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < configDatas.length)
         {
            _loc6_ = configDatas[_loc7_];
            if(_loc6_.remainDay >= 0)
            {
               _loc3_++;
            }
            _loc7_++;
         }
         this.txtTips.text = Unify.tip(696,_loc3_);
         if(this.tabbar.tabbarIndex == 1)
         {
            this.txtTips.text = Unify.tip(1254);
         }
         MonthCardBridge.panel(this.mainPanel,this.txtTips);
      }
      
      override public function dispose() : void
      {
         if(btnHelp)
         {
            btnHelp.removeEventListener("mouseOver",onMOver);
            btnHelp = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.JudgmentManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import localmonthcard.MonthCardBridge;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.MonthCardVo;
import modules.basic.BasicView;
import modules.monthCard.model.MonthCardProxy;
import modules.utils.IconLoad;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var icon:MovieClip;
   
   private var btn:SimpleButton;
   
   private var txt:TextField;
   
   private var vo:MonthCardVo;
   
   private var iconLoad:IconLoad;
   
   private var dayStr:String = "每日可领取元宝： ";
   
   private var useTimeStr:String = "";
   
   private var txtTime:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      icon = param1["icon"];
      btn = param1["btn"];
      txt = TextManager.createTextMultiline(123,8,320,80,18,16777164);
      param1.addChild(txt);
      txtTime = TextManager.createTextField(245,89,198,25,"left",18,16737792);
      param1.addChild(txtTime);
      btn.addEventListener("click",onClick);
   }
   
   private function loadCard() : void
   {
      if(iconLoad)
      {
         iconLoad.removeFromParent(true);
         iconLoad = null;
      }
      iconLoad = new IconLoad();
      mainPanel.addChild(iconLoad);
      iconLoad.load(iconLoad.getIconUrlByType("monthCard",vo.icon),0,0);
      iconLoad.addEventListener("mouseOver",onTips);
   }
   
   private function onTips(param1:MouseEvent) : void
   {
      MonthCardBridge.tip(this.vo,this.iconLoad);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:String = ItemVoManager.getIns().getTipIdAndReplaces(389,"num",[vo.count,vo.name]);
      againSure(0,_loc2_).backFunction = sendMessage;
   }
   
   private function sendMessage() : void
   {
      this.newDispatchEvent("event-click",{"cardId":vo.id});
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as MonthCardVo;
      loadCard();
      this.getMc("sweepIcon").visible = vo.monthType == 2;
      var _loc3_:String = dayStr + vo.dailyYuanBao;
      var _loc2_:String = "30天累计送 " + TipsManager.selectColor(String(vo.returnTotalYuanBao),"#FFFF00") + "元宝";
      var _loc4_:String = TipsManager.selectColor("价格：" + vo.count + "点券","#FFFF00");
      txt.htmlText = _loc3_ + "<br>" + _loc2_ + "<br>" + _loc4_;
      this.update();
      MonthCardBridge.cardText(this.vo,this.txt);
   }
   
   public function update() : void
   {
      var _loc1_:* = undefined;
      var _loc2_:Object = MonthCardProxy.monthCardData;
      btn.visible = true;
      icon.visible = false;
      txtTime.text = "";
      this.hide("txtBg");
      if(_loc2_ && vo)
      {
         if(JudgmentManager.getIns().getHasCard(_loc2_,vo.id))
         {
            if(vo.remainDay >= 0)
            {
               _loc1_ = vo.remainDay > 0 ? vo.remainDay + "天" : DateModelManager.getIns().getRemainDayAndTime(vo.expiredTime);
               useTimeStr = "有效期剩余" + _loc1_;
               txtTime.text = useTimeStr;
               this.show("txtBg");
            }
            else if(vo.underTime != "-1")
            {
               txtTime.text = DateModelManager.getIns().getTimeString(vo.underTime) + " 后下架";
            }
         }
         else if(vo.underTime != "-1")
         {
            txtTime.text = DateModelManager.getIns().getTimeString(vo.underTime) + " 后下架";
         }
         if(vo.underTime != "-1")
         {
            if(!DateModelManager.getIns().isTimeWithinByObj(vo))
            {
               if(vo.remainDay <= 0)
               {
                  buttonIsGray(btn,true);
                  txt.appendText("  活动到期");
               }
            }
         }
      }
      MonthCardBridge.cardTime(this.vo,this.txtTime,this.btn);
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         iconLoad.removeEventListener("mouseOver",onTips);
      }
      super.dispose();
   }
}
