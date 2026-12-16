package modules.recharge.view
{
   import com.ywxgame.face.IUpdate;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import modules.activity.model.ActivityProxy;
   import modules.recharge.iface.IRecharge;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class RechargeTotal extends RechargeBasic implements IRecharge
   {
      
      private var mcProgress:McProgressBar;
      
      private var txtExp:TextField;
      
      private var items:Array;
      
      public function RechargeTotal()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("total");
         super.render();
         initView();
         createPropBody();
         setConfigVo();
         update();
      }
      
      override protected function setConfigVo() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = CommonConfig.totalRecharge.split(";");
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("change",onItemClick);
            _loc2_.newAddEventListener("event-click",onItemClick);
            _loc3_++;
         }
      }
      
      private function onItemClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.type == "event-click")
         {
            _data = e.data;
            if(e.dataType == 0)
            {
               againSure(214).backFunction = (function():*
               {
                  var backFunction:Function;
                  return backFunction = function():void
                  {
                     var _loc1_:ActivityProxy = new ActivityProxy();
                     _loc1_.getReward(_data);
                  };
               })();
            }
            else if(e.dataType == 1)
            {
               callGetReward();
            }
         }
      }
      
      override protected function initView() : void
      {
         btnClose = mainPanel["btn_close"];
         btnRecharge = mainPanel["btn_recharge"];
         btnClose.addEventListener("click",onClick);
         btnRecharge.addEventListener("click",onClick);
         setNoMouseEvent(mainPanel["mcLight"]);
         mcProgress = getMcProgress(mainPanel["mcProgress"]);
         txtTips = createTextField(50,552,100,25,"left",18,0);
         txtExp = createTextField(445,134,87,23,"center",16,16777215);
         txtTime = createTextField(683,552,100,25,"left",18,0);
         txtTips.text = "活动期间内累计充值达到一定数额可领取豪华礼包";
         txtTime.text = ItemVoManager.getIns().getTipsContentById(250);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
         else if(param1.currentTarget == btnRecharge)
         {
            callGoRecharge();
         }
      }
      
      protected function createPropBody() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,90,0,76,361);
      }
      
      override public function update() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            IUpdate(items[_loc2_]).updateItem();
            _loc2_++;
         }
         var _loc1_:Item = items[3];
         txtExp.text = _loc1_.moneyData.fz + "/" + _loc1_.moneyData.fm;
         mcProgress.value = _loc1_.moneyData.fz / _loc1_.moneyData.fm;
      }
      
      override public function dispose() : void
      {
         btnClose.removeEventListener("click",onClick);
         btnRecharge.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.ActivityManager;
import com.ywxgame.models.manager.RechargeManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.vo.module.ItemVoManager;
import models.vo.module.RechargeActivityVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class Item extends BasicView implements IData, IUpdate
{
   
   private var vo:RechargeActivityVo;
   
   protected var ylqIcon:MovieClip;
   
   protected var btnGetReward:SimpleButton;
   
   private var mcLight:MovieClip;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("totalItem");
      btnGetReward = mainPanel["btn_getReward"];
      ylqIcon = mainPanel["ylqIcon"];
      mcLight = mainPanel["mcLight"];
      setNoMouseEvent(mcLight);
      btnGetReward.addEventListener("click",onClick);
      propMessage = createPropBodyMessage(0,0,4,2,5,5);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(vo.type > 100)
      {
         this.newDispatchEvent("event-click",{"activeId":vo.type},0);
      }
      else
      {
         this.newDispatchEvent("event-click",{"activeId":vo.id},1);
      }
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      var _loc4_:ItemVo = null;
      vo = ItemVoManager.getIns().getConfigVoById(int(param1),"RechargeActivity") as RechargeActivityVo;
      var _loc3_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      _loc5_ = 0;
      while(_loc5_ < _loc3_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_.itemIds[_loc5_],_loc3_.itemNums[_loc5_]);
         _loc2_.addPropByItemVo(_loc4_);
         _loc5_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   public function updateItem() : void
   {
      var _loc1_:Object = null;
      Unify.hide(ylqIcon,mcLight);
      buttonIsGray(btnGetReward,true);
      if(vo.type > 100)
      {
         if(ActivityManager.getIns().getRewardNum(vo.type) == -1)
         {
            buttonIsGray(btnGetReward,false);
            mcLight.visible = true;
         }
         else
         {
            ylqIcon.visible = true;
            btnGetReward.visible = false;
         }
      }
      else
      {
         _loc1_ = RechargeManager.getIns().getDataById(vo.id);
         if(_loc1_)
         {
            if(_loc1_.status == 1)
            {
               buttonIsGray(btnGetReward,false);
               mcLight.visible = true;
            }
            else if(_loc1_.status == 2)
            {
               ylqIcon.visible = true;
               btnGetReward.visible = false;
            }
         }
      }
   }
   
   public function get moneyData() : Object
   {
      var _loc3_:Object = RechargeManager.getIns().getDataById(vo.id);
      var _loc1_:int = 0;
      var _loc2_:int = 1000;
      if(_loc3_)
      {
         _loc1_ = int(_loc3_.ticket);
         if(_loc1_ >= 1000)
         {
            _loc2_ = 3000;
         }
         if(_loc1_ >= 3000)
         {
            _loc2_ = 10000;
         }
      }
      return {
         "fz":_loc1_,
         "fm":_loc2_
      };
   }
}
