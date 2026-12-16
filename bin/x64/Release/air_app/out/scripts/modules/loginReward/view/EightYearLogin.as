package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardOtherUserManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingRewardOtherUserVo;
   import modules.loginReward.iface.ILogin;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class EightYearLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int = 5;
      
      protected var currDay:int = 0;
      
      protected var item:Item;
      
      protected var tabbar:McTabBar;
      
      protected var isGet:Boolean;
      
      protected var todayHasGet:Boolean;
      
      protected var txtMoney:TextField;
      
      public function EightYearLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("eightYear");
         super.render();
         this.createTitleText(418,522,307,"",620,"center",20,15909313,true,5970972);
         this.txtMoney = this.createTextField(627,487,159,23,"center",16);
         btnClose = mainPanel["btn_close"];
         btnGetReward = mainPanel["btn_getReward"];
         btnClose.addEventListener("click",onClick);
         btnGetReward.addEventListener("click",onClick);
         datas = ItemVoManager.getIns().getConfigVosByKey("LandingRewardOtherUser");
         createTabbar();
         update();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.currentTarget == btnGetReward)
         {
            callGetReward();
         }
      }
      
      override public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            if(txtMoney.text == "")
            {
               getRewardHandler("otherUser");
            }
            else if(Unify.checkTicket(item.configVo.ticket))
            {
               againSure(0,Unify.tip(621,item.configVo.ticket)).backFunction = (function():*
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
         var _loc2_:int = tabbar.tabbarIndex;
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
}

import models.vo.module.LandingRewardOtherUserVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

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
