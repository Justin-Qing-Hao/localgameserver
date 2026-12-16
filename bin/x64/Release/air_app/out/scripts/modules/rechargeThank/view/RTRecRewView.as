package modules.rechargeThank.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.RechargeManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.activity.model.ActivityProxy;
   import modules.recharge.iface.IRecharge;
   import modules.recharge.view.RechargeBasic;
   import modules.utils.IconLoad;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class RTRecRewView extends RechargeBasic implements IRecharge
   {
      
      private var mcProgress:McProgressBar;
      
      private var txtExp:TextField;
      
      private var items:Array;
      
      private var icon:RoleLoad;
      
      private var title:IconLoad;
      
      private var txtBaoquan:TextField;
      
      public function RTRecRewView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("rechargeRewardPanel");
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
         _loc1_.shift();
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
         btnRecharge = mainPanel["btn_recharge"];
         btnRecharge.addEventListener("click",onClick);
         mcProgress = getMcProgress(mainPanel["mcProgress"]);
         txtExp = createTextField(453,481,87,23,"center",16,16777215);
         txtBaoquan = this.createTextField(611,427,163,23,"center",20);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         callGoRecharge();
      }
      
      protected function createPropBody() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new Item(mainPanel["item_" + _loc2_]);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,90,0,76,361);
      }
      
      override public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(txtExp)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               IUpdate(items[_loc2_]).updateItem();
               _loc2_++;
            }
            _loc1_ = items[3];
            txtExp.text = _loc1_.moneyData.fz + "/" + _loc1_.moneyData.fm;
            mcProgress.value = _loc1_.moneyData.fz / _loc1_.moneyData.fm;
            txtBaoquan.text = "已获得宝券：" + RechargeManager.getIns().rechargeTicket;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.ActivityManager;
import com.ywxgame.models.manager.RechargeManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.RechargeActivityVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IUpdate
{
   
   private var vo:RechargeActivityVo;
   
   private var mcLight:MovieClip;
   
   private var mcBtn:McButton;
   
   private var txtTip:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      mcBtn = createMcButton("mcBtn");
      mcLight = mcBtn.buttonmc["mcLight"];
      var _loc2_:int = int(mainPanel.name.split("_")[1]) + 1;
      mainPanel["mcMoney"].gotoAndStop(_loc2_);
      mainPanel["icon"].gotoAndStop(_loc2_);
      propMessage = createPropBodyMessage(43,138,1,1,5,5);
      mainPanel.addChild(propMessage);
      txtTip = this.createTextField(24,206,120,23,"left");
      mainPanel.addChild(txtTip);
      var _loc3_:Array = ["","解锁青铜级商品","解锁白银级商品","解锁黄金级商品","解锁玄金级商品","解锁灵玉级商品"];
      txtTip.text = _loc3_[_loc2_];
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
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
      var lock:MovieClip;
      var data:Object;
      var getCan:* = function():void
      {
         mcBtn.buttonIsEnabled(true);
         mcLight.visible = true;
         lock.gotoAndStop(2);
      };
      var getComplete:* = function():void
      {
         mcBtn.buttonmc.gotoAndStop(4);
         mcBtn.buttonmc.filters = null;
         lock.gotoAndStop(2);
      };
      Unify.hide(mcLight);
      mcBtn.buttonIsEnabled(false);
      mcBtn.buttonmc.gotoAndStop(1);
      lock = this.getMc("lock");
      lock.gotoAndStop(1);
      if(vo.type > 100)
      {
         if(ActivityManager.getIns().getRewardNum(vo.type) == -1)
         {
            getCan();
         }
         else
         {
            getComplete();
         }
      }
      else
      {
         data = RechargeManager.getIns().getDataById(vo.id);
         if(data)
         {
            if(data.status == 1)
            {
               getCan();
            }
            else if(data.status == 2)
            {
               getComplete();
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
         if(_loc1_ >= 10000)
         {
            _loc2_ = 20000;
         }
         if(_loc1_ >= 20000)
         {
            _loc2_ = 40000;
         }
      }
      return {
         "fz":_loc1_,
         "fm":_loc2_
      };
   }
}
