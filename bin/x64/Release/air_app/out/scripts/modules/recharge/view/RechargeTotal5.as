package modules.recharge.view
{
   import com.ywxgame.face.IUpdate;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.activity.model.ActivityProxy;
   import modules.recharge.iface.IRecharge;
   import modules.utils.IconLoad;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class RechargeTotal5 extends RechargeBasic implements IRecharge
   {
      
      private var mcProgress:McProgressBar;
      
      private var txtExp:TextField;
      
      private var items:Array;
      
      private var icon:RoleLoad;
      
      private var title:IconLoad;
      
      public function RechargeTotal5()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("total5");
         Unify.imageGray(mainPanel.getChildAt(0));
         super.render();
         initView();
         createPropBody();
         setConfigVo();
         loadIcon();
         update();
      }
      
      private function loadIcon() : void
      {
         var _loc1_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc2_:int = Unify.getRoleIdChange(_loc1_);
         icon = new RoleLoad();
         icon.setIdAndName(_loc2_,"rechargeReward");
         icon.x = 40;
         icon.y = 242;
         this.addChild(icon);
         title = new IconLoad();
         title.load(title.getIconUrlByType("recharge",CommonConfig.totalRechargeTitle));
         title.y = 70;
         title.newAddEventListener("complete",title.setCenterX);
         title.setCenterX();
         this.addChild(title);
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
         mcProgress = getMcProgress(mainPanel["mcProgress"]);
         txtTips = createTextField(20,560,100,25,"left",18,0);
         txtExp = createTextField(463,154,87,23,"center",16,16777215);
         txtTime = createTextField(640,560,100,25,"left",18,0);
         txtTips.text = ItemVoManager.getIns().getTipsContentById(405);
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
   
   public function Item(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      mcBtn = createMcButton("mcBtn");
      mcLight = mcBtn.buttonmc["mcLight"];
      mainPanel["mcMoney"].gotoAndStop(int(mainPanel.name.split("_")[1]) + 1);
      propMessage = createPropBodyMessage(24,163,4,2,5,5);
      mainPanel.addChild(propMessage);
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
      var data:Object;
      var getCan:* = function():void
      {
         mcBtn.buttonIsEnabled(true);
         mcLight.visible = true;
      };
      var getComplete:* = function():void
      {
         mcBtn.buttonmc.gotoAndStop(4);
         mcBtn.buttonmc.filters = null;
      };
      Unify.hide(mcLight);
      mcBtn.buttonIsEnabled(false);
      mcBtn.buttonmc.gotoAndStop(1);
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
      }
      return {
         "fz":_loc1_,
         "fm":_loc2_
      };
   }
}
