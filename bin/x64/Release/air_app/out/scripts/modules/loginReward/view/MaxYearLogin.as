package modules.loginReward.view
{
   import modules.loginReward.iface.ILogin;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MaxYearLogin extends LoginBasic implements ILogin
   {
      
      protected var tabbar:McTabBar;
      
      protected var maxYearView:MaxYearView;
      
      protected var rechargeView:RechargeView;
      
      protected var type:String;
      
      public function MaxYearLogin()
      {
         super();
      }
      
      public function setData(param1:String) : void
      {
         this.type = param1;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("maxYear");
         super.render();
         maxYearView = new MaxYearView(this.getMc("maxYearView"));
         rechargeView = new RechargeView(this.getMc("rechargeView"));
         maxYearView.newAddEventListener("event-click",onClickHandler);
         rechargeView.newAddEventListener("event-click",onClickHandler);
         this.addChild(maxYearView);
         this.addChild(rechargeView);
         Unify.hide(maxYearView,rechargeView);
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         var _loc1_:int = int(type.split("_")[1]) - 1;
         tabbar.tabbarIndex = _loc1_;
         this.hides(["btn1","btn2"]);
      }
      
      protected function onClickHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == maxYearView)
         {
            callGetReward();
         }
         else
         {
            routeHandler({
               "route":"getRewardGem",
               "activeId":rechargeView.param
            });
         }
      }
      
      override public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            if(maxYearView.txtMoney.text == "")
            {
               getRewardHandler("otherUser");
            }
            else if(Unify.checkTicket(maxYearView.item.configVo.ticket))
            {
               againSure(0,Unify.tip(621,maxYearView.item.configVo.ticket)).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     getRewardHandler("otherUserTicket");
                  };
               })();
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         Unify.hide(maxYearView,rechargeView);
         if(tabbar.tabbarIndex == 0)
         {
            Unify.show(maxYearView);
         }
         else
         {
            Unify.show(rechargeView);
         }
      }
      
      override public function update() : void
      {
         maxYearView.update();
         rechargeView.update();
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.newRemoveEventListener("change",onTabbarChange);
            tabbar.dispose();
            tabbar = null;
            maxYearView.newRemoveEventListener("event-click",onClickHandler);
            rechargeView.newRemoveEventListener("event-click",onClickHandler);
         }
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.LoginRewardOtherUserManager;
import com.ywxgame.models.manager.RechargeManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.configs.CommonConfig;
import models.managers.DateModelManager;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.LandingRewardOtherUserVo;
import models.vo.module.RechargeActivityVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.loginReward.iface.ILogin;
import modules.loginReward.view.LoginBasic;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class MaxYearView extends LoginBasic implements ILogin
{
   
   public var allDay:int = 5;
   
   public var currDay:int = 0;
   
   public var item:Item;
   
   public var tabbar:McTabBar;
   
   public var isGet:Boolean;
   
   public var todayHasGet:Boolean;
   
   public var txtMoney:TextField;
   
   public function MaxYearView(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      this.addChild(mainPanel);
      this.createTitleText(418,522,307,"",620,"center",20,15909313,true,5970972);
      this.txtMoney = this.createTextField(627,487,159,23,"center",16);
      btnGetReward = mainPanel["btn_getReward"];
      btnGetReward.addEventListener("click",onClick);
      datas = ItemVoManager.getIns().getConfigVosByKey("LandingRewardOtherUser");
      createTabbar();
      update();
   }
   
   override protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btnGetReward)
      {
         this.newDispatchEvent("event-click");
      }
   }
   
   protected function createTabbar() : void
   {
      var _loc9_:int = 0;
      var _loc8_:LandingRewardOtherUserVo = null;
      var _loc5_:String = null;
      var _loc2_:MovieClip = null;
      var _loc1_:IconLoad = null;
      var _loc7_:String = null;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      onePageNum = datas.length;
      item = new Item();
      this.addChild(item);
      var _loc6_:Array = [];
      _loc9_ = 0;
      while(_loc9_ < onePageNum)
      {
         _loc8_ = datas[_loc9_];
         _loc5_ = "btn" + (int(_loc9_ + 1));
         _loc2_ = mainPanel[_loc5_];
         _loc6_.push(_loc5_);
         _loc1_ = new IconLoad();
         _loc7_ = _loc8_.icon;
         if(_loc7_.split(";").length > 1)
         {
            _loc4_ = UserModelManager.getIns().playerUserVo1.charId;
            _loc3_ = Unify.getRoleFrame(_loc4_) - 1;
            _loc7_ = _loc7_.split(";")[_loc3_];
         }
         _loc1_.load(_loc1_.getIconUrlByType("landingReward",_loc7_));
         _loc1_.x = 7;
         _loc1_.y = -7;
         _loc2_.addChild(_loc1_);
         _loc9_++;
      }
      tabbar = this.getMcTabBar(_loc6_);
      tabbar.tabbarIndex = 0;
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:int = int(tabbar.tabbarIndex);
      var _loc3_:Object = datas[_loc2_];
      item.setData(_loc3_);
      txtMoney.text = "";
      setBtnEnabled(false);
      if(currDay == _loc2_)
      {
         setBtnEnabled(isGet);
         if(todayHasGet)
         {
            setBtnEnabled(true);
            txtMoney.text = "花" + _loc3_.ticket + "点券提前领取";
         }
      }
   }
   
   protected function setBtnEnabled(param1:Boolean) : void
   {
      btnGetReward.mouseEnabled = param1;
      imageIsGray(btnGetReward,!param1);
   }
   
   override public function update() : void
   {
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc1_:MovieClip = null;
      currDay = LoginRewardOtherUserManager.getIns().day;
      todayHasGet = LoginRewardOtherUserManager.getIns().todayIsGetReward;
      if(todayHasGet)
      {
         isGet = false;
         setBtnEnabled(isGet);
      }
      else if(currDay < allDay)
      {
         isGet = true;
      }
      _loc3_ = 0;
      while(_loc3_ < currDay)
      {
         _loc2_ = mainPanel["btn" + (int(_loc3_ + 1))];
         _loc1_ = getMovieClip("eightGet");
         _loc1_.mouseEnabled = false;
         this.addChild(_loc1_);
         _loc1_.x = _loc2_.x + 17;
         _loc1_.y = _loc2_.y + 50;
         _loc3_++;
      }
      if(currDay < allDay)
      {
         tabbar.tabbarIndex = currDay;
      }
      else
      {
         tabbar.tabbarIndex = allDay - 1;
      }
   }
   
   override public function dispose() : void
   {
      if(tabbar)
      {
         tabbar.newRemoveEventListener("change",onTabbarChange);
         tabbar.dispose();
         tabbar = null;
      }
      if(btnClose)
      {
         btnClose.removeEventListener("click",onClick);
      }
      btnGetReward.removeEventListener("click",onClick);
      super.dispose();
   }
}

class Item extends BasicView
{
   
   private var vo:LandingRewardOtherUserVo;
   
   public function Item()
   {
      super();
      this.x = 500;
      this.y = 438;
      this.createPropBody();
   }
   
   protected function createPropBody() : void
   {
      propMessage = this.createPropBodyMessage(0,0,3,3,14,0);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc4_:ItemVo = null;
      vo = param1 as LandingRewardOtherUserVo;
      var _loc3_:Array = Unify.getItemIdByString(vo.subType);
      var _loc2_:Array = Unify.getItemIdByString(vo.count);
      this.removePropBodyAll(propMessage);
      _loc5_ = 0;
      while(_loc5_ < _loc3_.length)
      {
         _loc4_ = new ItemVo(_loc3_[_loc5_],_loc2_[_loc5_]);
         propMessage.propBodys[_loc5_].addPropByItemVo(_loc4_);
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      propMessage.setCenterRank(_loc3_.length);
   }
   
   public function get configVo() : LandingRewardOtherUserVo
   {
      return vo;
   }
}

class RechargeView extends BasicView
{
   
   protected var btnGetReward:SimpleButton;
   
   protected var btnRecharge:SimpleButton;
   
   protected var vo:RechargeActivityVo;
   
   protected var getId:String;
   
   protected var txtMoney:TextField;
   
   protected var txtNum:TextField;
   
   protected var iconLoad:IconLoad;
   
   public function RechargeView(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      this.addChild(mainPanel);
      this.createTitleText(418,522,307,"",785,"center",20,15909313,true,5970972);
      btnGetReward = mainPanel["btn_getReward"];
      btnRecharge = mainPanel["btn_recharge"];
      btnGetReward.addEventListener("click",onClick);
      btnRecharge.addEventListener("click",onClick);
      vo = Unify.vo(CommonConfig.dayRecharge,"RechargeActivity");
      iconLoad = new IconLoad();
      iconLoad.x = 322;
      iconLoad.y = 165;
      iconLoad.load(iconLoad.getIconUrlByType("recharge",CommonConfig.dayRechargeTitle));
      mainPanel.addChild(iconLoad);
      mainPanel.setChildIndex(btnGetReward,mainPanel.numChildren - 1);
      mainPanel.setChildIndex(btnRecharge,mainPanel.numChildren - 1);
      txtMoney = this.createTextField(331,454,228,27,"center",20,16777113,true,11021056);
      txtNum = this.createTextField(499,215,156,25,"center",18,16750899,true);
      this.update();
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btnGetReward)
      {
         this.newDispatchEvent("event-click");
      }
      else
      {
         Unify.goTopUp();
      }
   }
   
   public function update() : void
   {
      var _loc7_:int = 0;
      var _loc5_:Object = null;
      var _loc4_:Array = RechargeManager.getIns().getDataByActivityId(CommonConfig.dayRecharge);
      var _loc2_:int = int(vo.receiveNum);
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      _loc7_ = 0;
      while(_loc7_ < _loc4_.length)
      {
         _loc5_ = _loc4_[_loc7_];
         if(_loc5_.status == 1)
         {
            _loc6_++;
            getId = _loc5_.id;
         }
         else if(_loc5_.status == 2)
         {
            _loc8_++;
         }
         _loc7_++;
      }
      if(_loc6_ == 0)
      {
         this.buttonIsGray(btnGetReward,true);
      }
      else
      {
         this.buttonIsGray(btnGetReward,_loc8_ >= _loc2_);
      }
      var _loc1_:String = CommonConfig.dayRecharge + DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
      var _loc3_:int = 0;
      _loc5_ = RechargeManager.getIns().getDataById(_loc1_);
      if(_loc5_)
      {
         _loc3_ = int(_loc5_.ticket);
      }
      txtMoney.text = Unify.tip(787,_loc3_);
      txtNum.text = Unify.tip(786,_loc8_);
   }
   
   public function get param() : String
   {
      return getId;
   }
   
   override public function dispose() : void
   {
      btnRecharge.removeEventListener("click",onClick);
      btnGetReward.removeEventListener("click",onClick);
      super.dispose();
   }
}
