package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardManager;
   import flash.display.MovieClip;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingRewardVo;
   import models.vo.players.ItemVo;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class SevenDayLoginFashion extends SevenDayLogin
   {
      
      protected var tabbar:McTabBar;
      
      protected var isGet:Boolean;
      
      protected var todayHasGet:Boolean;
      
      public function SevenDayLoginFashion()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("sevenDayFashion");
         this.initView();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
      }
      
      protected function initView() : void
      {
         light = getMovieClip("lightFashion");
         light.mouseEnabled = false;
         light.mouseChildren = false;
         createTitleText(438,487,206,ItemVoManager.getIns().getTipsContentById(290));
         datas = this.getData();
         createPropBody();
         createMcTabbar();
         btnGetReward = mainPanel["btn_getReward"];
         btnGetReward.addEventListener("click",onClick);
         update();
         setIcon();
      }
      
      protected function getData() : Array
      {
         return LoginRewardManager.getIns().getDatas(1);
      }
      
      private function createMcTabbar() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc1_:McButton = null;
         var _loc4_:Item = null;
         tabbar = new McTabBar();
         _loc6_ = 0;
         while(_loc6_ < allDay)
         {
            _loc5_ = _loc6_ + 1;
            _loc3_ = mainPanel["btn" + _loc5_];
            _loc2_ = getMovieClip("btnPanel");
            _loc1_ = new McButton();
            this.addChild(_loc2_);
            _loc2_.x = _loc3_.x;
            _loc2_.y = _loc3_.y;
            _loc3_.title.gotoAndStop(_loc5_);
            _loc1_.buttonmc = _loc2_;
            tabbar.addMcItem(_loc1_);
            _loc4_ = new Item(_loc3_);
            _loc4_.setData(datas[_loc6_]);
            _loc6_++;
         }
         tabbar.newAddEventListener("change",onTabbarChange);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         removePropBodyAll(propMessage);
         var _loc6_:LandingRewardVo = datas[tabbar.tabbarIndex];
         var _loc2_:Array = Unify.getItemIdByString(_loc6_.subType);
         var _loc4_:Array = Unify.getItemIdByString(_loc6_.count);
         Unify.hide(propMessage.array);
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = new ItemVo();
            _loc3_.setItemIdNum(_loc2_[_loc5_],_loc4_[_loc5_]);
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            propMessage.propBodys[_loc5_].visible = true;
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
         if(currDay == tabbar.tabbarIndex)
         {
            setBtnEnabled(isGet);
         }
         else
         {
            setBtnEnabled(false);
         }
      }
      
      protected function setIcon() : void
      {
         var _loc2_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc1_:int = Unify.getRoleFrame(_loc2_);
         var _loc5_:int = Unify.getRoleIdChange(_loc2_);
         var _loc3_:MovieClip = mainPanel["roleIcon"];
         var _loc4_:RoleLoad = new RoleLoad();
         _loc3_.addChild(_loc4_);
         _loc4_.setIdAndName(_loc5_,"loginReward");
      }
      
      override protected function createPropBody() : void
      {
         onePageNum = 4;
         propMessage = createPropBodyMessage(329,417,onePageNum,onePageNum,16);
      }
      
      protected function setBtnEnabled(param1:Boolean) : void
      {
         btnGetReward.mouseEnabled = param1;
         imageIsGray(btnGetReward,!param1);
      }
      
      override public function update() : void
      {
         currDay = LoginRewardManager.getIns().day;
         todayHasGet = LoginRewardManager.getIns().todayIsGetReward;
         this.updateView();
      }
      
      protected function updateView() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         if(light.parent)
         {
            light.parent.removeChild(light);
         }
         if(todayHasGet)
         {
            btnGetReward.removeEventListener("click",onClick);
            isGet = false;
            setBtnEnabled(isGet);
         }
         else if(currDay < allDay)
         {
            _loc2_ = mainPanel["btn" + (int(currDay + 1))];
            this.addChild(light);
            light.x = _loc2_.x + 2;
            light.y = _loc2_.y + 34;
            isGet = true;
         }
         _loc3_ = 0;
         while(_loc3_ < currDay)
         {
            _loc2_ = mainPanel["btn" + (int(_loc3_ + 1))];
            _loc1_ = getMovieClip("sevenGet");
            _loc1_.mouseEnabled = false;
            this.addChild(_loc1_);
            _loc1_.x = _loc2_.x + 25;
            _loc1_.y = _loc2_.y + 145;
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
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import models.vo.module.LandingRewardVo;
import modules.basic.BasicView;
import modules.utils.RoleLoad;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var container:MovieClip;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      container = param1["container"];
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:String = null;
      var _loc5_:LandingRewardVo = param1 as LandingRewardVo;
      var _loc2_:Array = _loc5_.icon.split(";");
      if(_loc2_.length > 2)
      {
         _loc4_ = _loc2_[Unify.getRoleFrame(userVo.charId) - 1];
      }
      else
      {
         _loc4_ = _loc5_.icon;
      }
      var _loc3_:RoleLoad = new RoleLoad();
      container.addChild(_loc3_);
      _loc4_ = _loc3_.getIconUrlByType("landingReward",_loc4_);
      _loc3_.load(_loc4_);
   }
}
