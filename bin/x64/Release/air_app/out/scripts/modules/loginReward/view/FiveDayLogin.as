package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardOtherManager;
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import modules.loginReward.iface.ILogin;
   import org.moon.event.MoonEvent;
   
   public class FiveDayLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int = 5;
      
      protected var currDay:int = 0;
      
      protected var items:Array = [];
      
      public function FiveDayLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("fiveDay");
         super.render();
         createTitleText(376,555,168,"",434,"center",18,16777215);
         datas = ItemVoManager.getIns().getConfigVosByKey("LandingRewardOther");
         createItem();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         update();
      }
      
      protected function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Item = null;
         _loc4_ = 0;
         while(_loc4_ < allDay)
         {
            _loc3_ = _loc4_ + 1;
            _loc1_ = mainPanel["btn" + _loc3_];
            _loc2_ = new Item(_loc1_);
            _loc2_.newAddEventListener("event-click",onReward);
            _loc2_.setData(datas[_loc4_]);
            this.items.push(_loc2_);
            _loc4_++;
         }
      }
      
      protected function onReward(param1:MoonEvent) : void
      {
         this.callGetReward();
      }
      
      override public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            getRewardHandler("other");
         }
      }
      
      override public function update() : void
      {
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:int = LoginRewardOtherManager.getIns().day;
         if(LoginRewardOtherManager.getIns().todayIsGetReward == false)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setType(1);
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = items[_loc4_];
            _loc2_.setType(0);
            _loc1_ = getMovieClip("threeGet");
            _loc1_.mouseEnabled = false;
            _loc2_.addGetIcon(_loc1_);
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc2_++;
            }
            items = null;
         }
         btnClose.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.LandingRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   protected var container:MovieClip;
   
   protected var light:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var vo:LandingRewardVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      container = param1["container"];
      light = param1["light"];
      btn = param1["btn"];
      btn.addEventListener("click",onClick);
      buttonIsGray(btn,true);
      light.visible = false;
      light.mouseEnabled = false;
      var _loc2_:int = 4;
      propMessage = createPropBodyMessage(5,122,_loc2_,2,2);
      param1.addChild(propMessage);
   }
   
   public function addGetIcon(param1:MovieClip) : void
   {
      mainPanel.addChild(param1);
      param1.x = btn.x + 11;
      param1.y = btn.y + 3;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc8_:String = null;
      var _loc9_:int = 0;
      var _loc4_:ItemVo = null;
      var _loc2_:PropBody = null;
      vo = param1 as LandingRewardVo;
      var _loc5_:Array = vo.icon.split(";");
      if(_loc5_.length > 2)
      {
         _loc8_ = _loc5_[Unify.getRoleFrame(userVo.charId) - 1];
      }
      else
      {
         _loc8_ = vo.icon;
      }
      var _loc7_:RoleLoad = new RoleLoad();
      container.addChild(_loc7_);
      _loc8_ = _loc7_.getIconUrlByType("landingReward",_loc8_);
      _loc7_.load(_loc8_);
      var _loc3_:Array = Unify.getItemIdByString(vo.subType);
      var _loc6_:Array = Unify.getItemIdByString(vo.count);
      _loc9_ = 0;
      while(_loc9_ < _loc3_.length)
      {
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_[_loc9_],_loc6_[_loc9_]);
         _loc2_ = propMessage.propBodys[_loc9_];
         _loc2_.addPropByItemVo(_loc4_);
         _loc9_++;
      }
      addPropBodyEvent(propMessage);
      this.checkWenHao();
   }
   
   override protected function addPropBodyEvent(param1:PropMessage) : void
   {
      var _loc4_:int = 0;
      var _loc2_:PropBody = null;
      var _loc3_:int = int(param1.propBodys.length);
      _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         _loc2_ = param1.propBodys[_loc4_];
         if(_loc2_.prop && _loc2_.prop.propType != 9999)
         {
            _loc2_.addEvent();
            _loc2_.newAddEventListener("click",onMousePropHandler);
            _loc2_.newAddEventListener("mouseOver",onMousePropHandler);
         }
         _loc4_++;
      }
   }
   
   public function setType(param1:int) : void
   {
      if(param1 == 1)
      {
         light.visible = true;
         btn.visible = true;
         buttonIsGray(btn,false);
      }
      else
      {
         light.visible = false;
         btn.visible = false;
      }
      this.checkWenHao();
   }
   
   protected function checkWenHao() : void
   {
      var _loc2_:TextField = null;
      var _loc1_:PropBody = propMessage.propBodys[0];
      if(_loc1_.prop.propType == 9999)
      {
         btn.visible = false;
         light.visible = false;
         _loc2_ = TextManager.createTextMultiline(7,241,122,60,16,0);
         _loc2_.htmlText = TipsManager.align(vo.describe,"center");
         mainPanel.addChild(_loc2_);
      }
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         btn.removeEventListener("click",onClick);
      }
      super.dispose();
   }
}
