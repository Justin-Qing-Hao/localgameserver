package modules.growthChallenge.view
{
   import com.ywxgame.models.manager.LoginRewardManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.LandingRewardVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class GCLoginView extends BasicView
   {
      
      protected var allDay:int = 8;
      
      protected var currDay:int = 0;
      
      protected var item:Item;
      
      protected var tabbar:McTabBar;
      
      protected var txtDay:TextField;
      
      protected var isGet:Boolean;
      
      protected var todayHasGet:Boolean;
      
      protected var datas:Array;
      
      protected var btnGetReward:SimpleButton;
      
      public var actId:int;
      
      public function GCLoginView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("LoginView");
         super.render();
         this.createTitleText(557,503,206,"",290,"center",18,16777215);
         this.txtDay = this.createTextField(671,194,20,32,"center",24,16777164);
         btnGetReward = mainPanel["btn_getReward"];
         datas = LoginRewardManager.getIns().getDatas(100);
         actId = datas[0].activityId;
         createTabbar();
         update();
      }
      
      protected function createTabbar() : void
      {
         var _loc11_:int = 0;
         var _loc10_:LandingRewardVo = null;
         var _loc5_:String = null;
         var _loc2_:MovieClip = null;
         var _loc1_:IconLoad = null;
         var _loc9_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:TextField = null;
         var _loc7_:int = int(datas.length);
         item = new Item();
         this.addChild(item);
         var _loc6_:Array = [];
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc10_ = datas[_loc11_];
            _loc5_ = "btn" + (int(_loc11_ + 1));
            _loc2_ = mainPanel[_loc5_];
            _loc6_.push(_loc5_);
            _loc1_ = new IconLoad();
            _loc9_ = _loc10_.icon;
            if(_loc9_.split(";").length > 1)
            {
               _loc4_ = UserModelManager.getIns().playerUserVo1.charId;
               _loc3_ = Unify.getRoleFrame(_loc4_) - 1;
               _loc9_ = _loc9_.split(";")[_loc3_];
            }
            _loc1_.load(_loc1_.getIconUrlByType("landingReward",_loc9_));
            _loc1_.x = 16;
            _loc1_.y = 4;
            _loc2_.addChild(_loc1_);
            _loc8_ = this.createTextField(20,92,79,23,"center",16,16777113);
            _loc8_.text = _loc10_.name;
            _loc2_.addChild(_loc8_);
            _loc11_++;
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
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         currDay = LoginRewardManager.getIns().day;
         todayHasGet = LoginRewardManager.getIns().todayIsGetReward;
         if(todayHasGet)
         {
            btnGetReward.mouseEnabled = false;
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
            _loc1_.x = _loc2_.x + 10;
            _loc1_.y = _loc2_.y + 30;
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
      this.x = 554;
      this.y = 231;
      this.createPropBody();
   }
   
   protected function createPropBody() : void
   {
      propMessage = this.createPropBodyMessage(0,0,4,4,5,5);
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
