package modules.loginReward.view
{
   import com.ywxgame.models.manager.LoginRewardOtherManager;
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import modules.loginReward.iface.ILogin;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class NewYearLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int;
      
      protected var currDay:int = 0;
      
      protected var items:Array = [];
      
      protected var item:Item;
      
      protected var type:int = 0;
      
      public function NewYearLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initView();
         super.render();
      }
      
      protected function initView() : void
      {
         mainPanel = addMovieClip("newYear");
         createTitleText(313,170,306,"",746,"center",20,16777011,true);
         createTitleText(311,521,306,"",747,"center",18,16772304,true);
         datas = ItemVoManager.getIns().getConfigVosByKey("LandingRewardOther");
         allDay = datas.length;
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
         this.item = param1.currentTarget as Item;
         this.type = int(param1.data);
         this.callGetReward();
      }
      
      override public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            if(type == 0)
            {
               getRewardHandler("other");
            }
            else if(Unify.checkTicket(item.configVo.ticket))
            {
               againSure(0,Unify.tip(621,item.configVo.ticket)).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     getRewardHandler("otherTicket");
                  };
               })();
            }
         }
      }
      
      override public function update() : void
      {
         var _loc3_:Item = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc5_:int = LoginRewardOtherManager.getIns().day;
         var _loc4_:Boolean = LoginRewardOtherManager.getIns().todayIsGetReward;
         if(_loc4_)
         {
            _loc2_ = _loc5_;
            if(_loc2_ < items.length)
            {
               _loc3_ = items[_loc2_];
               _loc3_.setType(2);
            }
         }
         else
         {
            _loc3_ = items[_loc5_];
            _loc3_.setType(1);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = items[_loc6_];
            _loc3_.setType(0);
            _loc1_ = getMovieClip("threeGet");
            _loc1_.mouseEnabled = false;
            _loc3_.addGetIcon(_loc1_);
            _loc6_++;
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
import flash.text.TextField;
import models.vo.module.LandingRewardOtherVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   protected var container:MovieClip;
   
   protected var light:MovieClip;
   
   protected var btn:McMoreButton;
   
   private var vo:LandingRewardOtherVo;
   
   private var txt:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      container = param1["container"];
      light = param1["light"];
      btn = this.createMcMoreButton("btn");
      mcbuttonIsGray(btn,true);
      light.visible = false;
      light.mouseEnabled = false;
      var _loc2_:int = 4;
      propMessage = createPropBodyMessage(28,102,_loc2_,2,2);
      param1.addChild(propMessage);
      txt = this.createTextField(36,279,112,22,"center");
      param1.addChild(txt);
   }
   
   public function addGetIcon(param1:MovieClip) : void
   {
      mainPanel.addChild(param1);
      param1.x = btn.buttonmc.x + 11;
      param1.y = btn.buttonmc.y + 3;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",btn.currentPage);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc7_:String = null;
      var _loc8_:int = 0;
      var _loc3_:ItemVo = null;
      vo = param1 as LandingRewardOtherVo;
      var _loc4_:Array = vo.icon.split(";");
      if(_loc4_.length > 2)
      {
         _loc7_ = _loc4_[Unify.getRoleFrame(userVo.charId) - 1];
      }
      else
      {
         _loc7_ = vo.icon;
      }
      var _loc6_:RoleLoad = new RoleLoad();
      container.addChild(_loc6_);
      _loc7_ = _loc6_.getIconUrlByType("landingReward",_loc7_);
      _loc6_.load(_loc7_);
      var _loc2_:Array = Unify.getItemIdByType(vo.type,vo.subType);
      var _loc5_:Array = Unify.getItemIdByString(vo.count);
      Unify.hide(propMessage.array);
      _loc8_ = 0;
      while(_loc8_ < _loc2_.length)
      {
         _loc3_ = new ItemVo();
         _loc3_.setItemIdNum(_loc2_[_loc8_],_loc5_[_loc8_]);
         propMessage.propBodys[_loc8_].addPropByItemVo(_loc3_);
         propMessage.propBodys[_loc8_].visible = true;
         _loc8_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   public function setType(param1:int) : void
   {
      txt.text = "";
      if(param1 == 0)
      {
         light.visible = false;
         btn.visible = false;
      }
      else
      {
         light.visible = true;
         btn.visible = true;
         mcbuttonIsGray(btn,false);
         btn.currentPage = param1 - 1;
         if(param1 == 2)
         {
            light.visible = false;
            txt.text = "消耗：" + vo.ticket + "点券";
         }
      }
   }
   
   public function mcbuttonIsGray(param1:McMoreButton, param2:Boolean) : void
   {
      param1.buttonIsEnabled(!param2);
      param1.currentPage = param2 ? 1 : 0;
   }
   
   public function get configVo() : LandingRewardOtherVo
   {
      return vo;
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         btn.dispose();
         btn = null;
      }
      super.dispose();
   }
}
