package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.LandingRewardVo;
   import modules.loginReward.iface.ILogin;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class EightDayLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int = 8;
      
      protected var currDay:int = 0;
      
      protected var item:Item;
      
      protected var tabbar:McTabBar;
      
      protected var txtDay:TextField;
      
      protected var isGet:Boolean;
      
      protected var todayHasGet:Boolean;
      
      public function EightDayLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("eightDay");
         super.render();
         this.createTitleText(557,503,206,"",290,"center",18,16777215);
         this.txtDay = this.createTextField(841,165,20,32,"center",24,16777164);
         btnClose = mainPanel["btn_close"];
         btnGetReward = mainPanel["btn_getReward"];
         btnClose.addEventListener("click",onClick);
         btnGetReward.addEventListener("click",onClick);
         datas = LoginRewardManager.getIns().getDatas(1);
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
      
      protected function createTabbar() : void
      {
         var _loc10_:int = 0;
         var _loc9_:LandingRewardVo = null;
         var _loc5_:String = null;
         var _loc2_:MovieClip = null;
         var _loc1_:IconLoad = null;
         var _loc8_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:TextField = null;
         onePageNum = datas.length;
         item = new Item();
         this.addChild(item);
         var _loc6_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < onePageNum)
         {
            _loc9_ = datas[_loc10_];
            _loc5_ = "btn" + (int(_loc10_ + 1));
            _loc2_ = mainPanel[_loc5_];
            _loc6_.push(_loc5_);
            _loc1_ = new IconLoad();
            _loc8_ = _loc9_.icon;
            if(_loc8_.split(";").length > 1)
            {
               _loc4_ = UserModelManager.getIns().playerUserVo1.charId;
               _loc3_ = Unify.getRoleFrame(_loc4_) - 1;
               _loc8_ = _loc8_.split(";")[_loc3_];
            }
            _loc1_.load(_loc1_.getIconUrlByType("landingReward",_loc8_));
            _loc1_.x = 16;
            _loc1_.y = 4;
            _loc2_.addChild(_loc1_);
            _loc7_ = this.createTextField(18,92,79,23,"center",16,16777113);
            _loc7_.text = _loc9_.name;
            _loc2_.addChild(_loc7_);
            _loc10_++;
         }
         tabbar = this.getMcTabBar(_loc6_);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.txtDay.text = String(tabbar.tabbarIndex + 1);
         var _loc2_:Object = datas[tabbar.tabbarIndex];
         item.setData(_loc2_);
         if(currDay == tabbar.tabbarIndex)
         {
            setBtnEnabled(isGet);
         }
         else
         {
            setBtnEnabled(false);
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
         currDay = LoginRewardManager.getIns().day;
         todayHasGet = LoginRewardManager.getIns().todayIsGetReward;
         if(todayHasGet)
         {
            btnGetReward.removeEventListener("click",onClick);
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
            _loc1_.x = _loc2_.x + 2;
            _loc1_.y = _loc2_.y + 62;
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

import models.vo.module.LandingRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   public function Item()
   {
      super();
      this.x = 789;
      this.y = 252;
      this.createPropBody();
   }
   
   protected function createPropBody() : void
   {
      propMessage = this.createPropBodyMessage(0,0,4,2,5,5);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc4_:ItemVo = null;
      var _loc6_:LandingRewardVo = param1 as LandingRewardVo;
      var _loc3_:Array = Unify.getItemIdByString(_loc6_.subType);
      var _loc2_:Array = Unify.getItemIdByString(_loc6_.count);
      this.removePropBodyAll(propMessage);
      _loc5_ = 0;
      while(_loc5_ < _loc3_.length)
      {
         _loc4_ = new ItemVo(_loc3_[_loc5_],_loc2_[_loc5_]);
         propMessage.propBodys[_loc5_].addPropByItemVo(_loc4_);
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
   }
}
