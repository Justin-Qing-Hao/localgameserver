package modules.rechargeThank3.view
{
   import com.ywxgame.face.IUpdate;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import modules.activity.model.ActivityProxy;
   import modules.recharge.iface.IRecharge;
   import modules.recharge.view.RechargeBasic;
   import modules.utils.IconLoad;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class RTRechargeView extends RechargeBasic implements IRecharge
   {
      
      protected var mcProgress:McProgressBar;
      
      protected var txtExp:TextField;
      
      protected var items:Array;
      
      protected var icon:RoleLoad;
      
      protected var title:IconLoad;
      
      public function RTRechargeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("total6");
         Unify.imageGray(mainPanel.getChildAt(0));
         super.render();
         initView();
         createPropBody();
         setConfigVo();
         loadIcon();
         update();
      }
      
      protected function loadIcon() : void
      {
         var _loc1_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc2_:int = Unify.getRoleIdChange(_loc1_);
         icon = new RoleLoad();
         icon.setIdAndName(_loc2_,"rechargeReward");
         icon.x = 66;
         icon.y = 252;
         this.addChild(icon);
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
            if(_loc1_[_loc3_] > 0)
            {
               _loc2_.setData(_loc1_[_loc3_]);
               _loc2_.newAddEventListener("change",onItemClick);
               _loc2_.newAddEventListener("event-click",onItemClick);
            }
            _loc3_++;
         }
      }
      
      protected function onItemClick(param1:MoonEvent) : void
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
         txtExp = createTextField(440,142,87,23,"center",16,16777215);
      }
      
      override protected function onClick(param1:MouseEvent) : void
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
         while(_loc2_ < 6)
         {
            _loc1_ = new Item(mainPanel["item_" + _loc2_],moduleName);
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
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.module.ItemVoManager;
import models.vo.module.RechargeActivityVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IUpdate
{
   
   protected var vo:RechargeActivityVo;
   
   protected var mcLight:MovieClip;
   
   protected var mcBtn:McButton;
   
   protected var txtBj:TextField;
   
   protected var rewardSelect:RewardSelect;
   
   public function Item(param1:MovieClip, param2:String)
   {
      super();
      mainPanel = param1;
      this.moduleName = param2;
      mcBtn = createMcButton("mcBtn");
      mcLight = mcBtn.buttonmc["mcLight"];
      var _loc3_:int = int(mainPanel.name.split("_")[1]) + 1;
      mainPanel["mcMoney"].gotoAndStop(_loc3_);
      propMessage = createPropBodyMessage(17,155,4,2,5,5);
      this.addItem(propMessage);
      help = new BasicHelp(mainPanel);
      txtBj = this.createTextField(83,286,55,23,"left",16);
      this.addItem(txtBj);
      rewardSelect = new RewardSelect(param2,_loc3_);
      rewardSelect.newAddEventListener("event-click",onSelect);
   }
   
   protected function onSelect(param1:MoonEvent) : void
   {
      var _loc2_:int = int(param1.data);
      if(vo.type > 100)
      {
         this.newDispatchEvent("event-click",{
            "activeId":vo.type,
            "i":_loc2_
         },0);
      }
      else
      {
         this.newDispatchEvent("event-click",{
            "activeId":vo.id,
            "i":_loc2_
         },1);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.parent.parent.addChild(rewardSelect);
      rewardSelect.setData(vo);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc8_:int = 0;
      var _loc2_:PropBody = null;
      var _loc4_:ItemVo = null;
      var _loc5_:Array = null;
      var _loc7_:TextField = null;
      var _loc6_:PropBody = null;
      vo = ItemVoManager.getIns().getConfigVoById(int(param1),"RechargeActivity") as RechargeActivityVo;
      var _loc3_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      var _loc9_:RewardVo = Unify.vo(vo.rewardId2,"Reward");
      this.hidePropBody(propMessage);
      _loc8_ = 0;
      while(_loc8_ < _loc3_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc8_];
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_.itemIds[_loc8_],_loc3_.itemNums[_loc8_]);
         _loc2_.addPropByItemVo(_loc4_);
         _loc2_.visible = true;
         _loc8_++;
      }
      txtBj.text = _loc9_.count;
      if(_loc3_.itemIds.length == 1)
      {
         propMessage.addChildAt(getMovieClip("itemBg"),0);
         _loc2_.x = 31;
         _loc2_.y = 31;
         _loc5_ = CommonConfig.rechargeTip.split(";");
         _loc7_ = this.createTextField(12,260,132,23,"center",16,0);
         mainPanel.addChild(_loc7_);
         _loc7_.text = _loc5_[0];
         _loc6_ = propMessage.propBodys[1];
         _loc6_.visible = true;
         _loc6_.alpha = 0;
         _loc6_.addPropByItemVo(new ItemVo(_loc5_[1],0));
         _loc6_.x = 0;
         _loc6_.y = _loc7_.y - propMessage.y;
         _loc6_.width = 132;
         _loc6_.height = 23;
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
      if(!vo)
      {
         return;
      }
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

class RewardSelect extends BasicView
{
   
   protected var txtName1:TextField;
   
   protected var txtName2:TextField;
   
   protected var frame:int;
   
   public function RewardSelect(param1:String, param2:int)
   {
      super();
      this.moduleName = param1;
      this.frame = param2;
   }
   
   override protected function render() : void
   {
      this.mainPanel = this.addMovieClipAt("rewardSelect");
      this.createTitleText(297,158,315,"请从以下2种奖励方式选择一种领取",0,"center",20);
      txtName1 = this.createTextField(289,359,116,23,"center",16,0);
      txtName2 = this.createTextField(526,359,116,23,"center",16,0);
      this.addBtnEventByName("btn_0");
      this.addBtnEventByName("btn_1");
      this.addBtnEventByName("btn_close");
      propMessage = this.createPropBodyMessage(0,0,5);
      Unify.displayRank(propMessage.array,2,3,3,288,229);
      propMessage.propBodys[4].x = 553;
      propMessage.propBodys[4].y = 261;
      var _loc1_:MovieClip = this.getMc("titleNum");
      _loc1_.gotoAndStop(frame);
   }
   
   public function setData(param1:RechargeActivityVo) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      var _loc4_:ItemVo = null;
      var _loc3_:RewardVo = Unify.vo(param1.rewardId,"Reward");
      var _loc6_:RewardVo = Unify.vo(param1.rewardId2,"Reward");
      this.removePropBodyAll(propMessage);
      _loc5_ = 0;
      while(_loc5_ < _loc3_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_.itemIds[_loc5_],_loc3_.itemNums[_loc5_]);
         _loc2_.addPropByItemVo(_loc4_);
         _loc5_++;
      }
      _loc2_ = propMessage.propBodys[4];
      _loc4_ = new ItemVo();
      _loc4_.setItemIdNum(_loc6_.itemIds[0],_loc6_.itemNums[0]);
      _loc2_.addPropByItemVo(_loc4_);
      this.addPropBodyEvent(propMessage);
      txtName1.text = txtName2.text = "解锁" + param1.describe;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.target.name;
      if(_loc2_ != "btn_close")
      {
         this.newDispatchEvent("event-click",_loc2_.split("_")[1]);
      }
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_0");
      this.removeBtnEventByName("btn_1");
      this.removeBtnEventByName("btn_close");
   }
}
