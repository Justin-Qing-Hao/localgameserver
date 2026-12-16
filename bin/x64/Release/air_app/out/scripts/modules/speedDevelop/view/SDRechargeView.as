package modules.speedDevelop.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.RoleIconVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class SDRechargeView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var count:int = 0;
      
      protected var txtCount:TextField;
      
      protected var txtTicket:TextField;
      
      protected var rechargeId:int = 0;
      
      public function SDRechargeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rechargePanel");
         super.render();
         this.createtTitleTextMultiline(103,151,621,50,SDProxy.getSDVo().tips4,0,16);
         txtCount = this.createTextField(187,448,180,23);
         txtTicket = this.createTextField(167,487,201,23,"center",16,16505310);
         help = new BasicHelp(mainPanel);
         help.displayEvent("btn_gift",0,SDProxy.getSDVo().tips3);
         createProp();
         update();
         addIcon();
      }
      
      protected function addIcon() : void
      {
         var _loc1_:int = int(SDProxy.getSDVo().roleIconId.split(";")[1]);
         var _loc3_:RoleIconVo = Unify.vo(_loc1_,"RoleIcon");
         var _loc2_:IconLoad = new IconLoad();
         this.getMc("content").addChild(_loc2_);
         _loc2_.load(_loc2_.getIconUrlByType("role",_loc3_.activityBodyIcon));
      }
      
      protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemView = null;
         var _loc1_:Array = SDProxy.getSDVo().shopId.split(";");
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = new ItemView(this.getMc("item" + _loc3_));
            _loc2_.setData(int(_loc1_[_loc3_]));
            _loc2_.newAddEventListener("event-click",onClick);
            items.push(_loc2_);
            _loc3_++;
         }
         rechargeId = SDProxy.getSDVo().singleRecharge_activityId;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = this.getTicket();
         txtTicket.text = SDProxy.getSDVo().tips5 + _loc2_;
         var _loc1_:SimpleButton = this.getBtn("btn_gift");
         var _loc4_:Boolean = ActivityManager.getIns().isGetFreeGiftSD(SDProxy.getSDVo().welfareId);
         this.getMc("ylqIcon").visible = _loc4_;
         _loc1_.mouseEnabled = !_loc4_;
         this.redPointUpdate(_loc1_,!_loc4_,14,14);
         count = Unify.speedDevelopRecNum;
         var _loc3_:Object = RechargeManager.getIns().getDataById(rechargeId);
         txtCount.text = "可领取奖励次数：" + count + "次";
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            items[_loc5_].update();
            _loc5_++;
         }
      }
      
      public function getTicket() : int
      {
         return int(RechargeManager.getIns().getTicketById(rechargeId));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class ItemView extends BasicView
{
   
   protected var shopVo:ShopVo;
   
   public function ItemView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
   }
   
   public function setData(param1:int) : void
   {
      var _loc8_:int = 0;
      var _loc4_:PropBody = null;
      var _loc6_:ItemVo = null;
      shopVo = Unify.vo(param1,"Shop");
      var _loc5_:Array = shopVo.getSellSubTypeCount();
      var _loc2_:Array = _loc5_[0];
      var _loc7_:Array = _loc5_[1];
      var _loc3_:int = int(_loc2_.length);
      propMessage = this.createPropBodyMessage(140,29,_loc3_,_loc3_,10);
      propMessage.setCenterRank(_loc3_);
      this.addItem(propMessage);
      _loc8_ = 0;
      while(_loc8_ < _loc3_)
      {
         _loc4_ = propMessage.propBodys[_loc8_];
         _loc6_ = new ItemVo(_loc2_[_loc8_],_loc7_[_loc8_]);
         _loc4_.addPropByItemVo(_loc6_);
         _loc8_++;
      }
      addPropBodyEvent(propMessage);
      this.addBtnEventByName("btn_getReward");
      update();
   }
   
   public function update() : void
   {
      var _loc2_:int = ShopMallManager.getIns().getLimitCount(shopVo);
      var _loc1_:Boolean = _loc2_ == 0;
      this.getMc("ylqIcon").visible = _loc1_;
      this.getBtn("btn_getReward").visible = !_loc1_;
      if(!_loc1_)
      {
         this.btnIsMouseEnabled(this.getBtn("btn_getReward"),Unify.speedDevelopRecNum > 0);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(Unify.speedDevelopRecNum == 0)
      {
         this.alert(0,"奖励领取次数不足");
         return;
      }
      this.newDispatchEvent("event-click",{
         "shopId":shopVo.id,
         "count":1
      });
   }
}
