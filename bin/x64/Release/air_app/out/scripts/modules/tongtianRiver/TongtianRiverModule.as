package modules.tongtianRiver
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.TTRManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.OpenTimeVo;
   import models.vo.module.TongtianRiverVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.TimeTextManager;
   import modules.utils.Unify;
   import modules.utils.time.TimeText;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class TongtianRiverModule extends BasicModule
   {
      
      private var txtOpen:TextField;
      
      private var txtNum:TextField;
      
      private var openVo:OpenTimeVo;
      
      private var timeReward:TimeReward;
      
      private var btnOrigin:SimpleButton;
      
      private var myEvents:Array = [];
      
      private var txtTime:TimeText;
      
      private var btnRefresh:SimpleButton;
      
      private var myReward:MyRewardData;
      
      public function TongtianRiverModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createMyReward();
         this.createTime();
         this.createTxt();
         this.createTextTime();
         this.setData();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(639);
         this.getBtn("btn_upgarde").visible = false;
      }
      
      private function createMyReward() : void
      {
         myReward = new MyRewardData(this.getMc("rewardIcon"));
         this.addChild(myReward);
      }
      
      private function createTextTime() : void
      {
         btnRefresh = mainPanel["btn_refresh"];
         txtTime = TimeTextManager.getIns().createTimeText("TongtianRiverModule",30,16777215,18,"center");
         txtTime.timeOverFun = timeOverFun;
         mainPanel.addChild(txtTime.text);
         txtTime.text.x = btnRefresh.x + (btnRefresh.width - txtTime.text.width) / 2;
         txtTime.text.y = btnRefresh.y + 20;
         Unify.addGlowFilter(txtTime.text,0);
         if(txtTime.downTime > 0)
         {
            buttonIsGray(btnRefresh,true);
         }
      }
      
      private function timeOverFun() : void
      {
         buttonIsGray(btnRefresh,false);
      }
      
      public function setRefreshTime() : void
      {
         txtTime.setTime();
         buttonIsGray(btnRefresh,true);
      }
      
      private function createTime() : void
      {
         btnOrigin = this.getBtn("btn_origin");
         timeReward = new TimeReward(this.getMc("time"));
         timeReward.newAddEventListener("event-click",onClick);
         timeReward.newAddEventListener("TIME_OVER",onTimeOver);
         timeReward.getMainPanel().x = btnOrigin.x;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function onTimeOver(param1:MoonEvent) : void
      {
         this.newDispatchEvent("TIME_OVER");
      }
      
      protected function createTxt() : void
      {
         txtOpen = this.createTextField(43,64,857,23,"center",16,14219519);
         txtNum = this.createTextField(96,560,754,25,"center",18,2240635);
         mainPanel.addChild(txtOpen);
         mainPanel.addChild(txtNum);
      }
      
      protected function setData() : void
      {
         var _loc1_:int = Unify.getOpenTimeId(CommonConfig.openTimeTongtian);
         openVo = Unify.vo(_loc1_,"OpenTime") as OpenTimeVo;
         this.updateData();
      }
      
      public function updateData() : void
      {
         this.updateText();
         this.updateEscort();
      }
      
      public function showReward() : void
      {
         myReward.showReward();
      }
      
      private function updateEscort() : void
      {
         Unify.hide(timeReward.getMainPanel(),btnOrigin);
         this.removeMyEventData();
         this.myReward.clear();
         if(TTRManager.getIns().escortData)
         {
            timeReward.getMainPanel().visible = true;
            timeReward.setData();
            this.updateMyEvent();
         }
         else
         {
            btnOrigin.visible = true;
         }
      }
      
      protected function removeMyEventData() : void
      {
         for each(var _loc1_:MyEventData in myEvents)
         {
            _loc1_.removeFromParent(true);
            _loc1_ = null;
         }
         myEvents.length = 0;
      }
      
      public function updateMyReward(param1:Object) : void
      {
         this.myReward.setData(param1);
      }
      
      public function updateMyEvent() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MyEventData = null;
         var _loc4_:Array = TTRManager.getIns().escortData.robEvents;
         var _loc2_:int = int(_loc4_.length);
         removeMyEventData();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new MyEventData(this.getMovieClip("eventItem"),JSON.parse(_loc4_[_loc3_]));
            mainPanel.addChild(_loc1_);
            myEvents.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(myEvents,_loc2_,10,0,81,508);
      }
      
      public function updateNum() : void
      {
         updateText();
      }
      
      private function updateText() : void
      {
         var _loc8_:int = 0;
         txtOpen.text = openVo.isOpen == 1 ? openVo.describe + "  " + openVo.time.replace(";","  ") : openVo.noTime;
         var _loc2_:TongtianRiverVo = TTRManager.getIns().commonVo;
         var _loc1_:EveryDaySetting = EveryDaySetting.getIns();
         var _loc7_:int = 3;
         var _loc6_:Array = ["今日还可护送次数：","今日还可请教次数：","帮助玩家护送次数："];
         var _loc5_:Array = [_loc2_.tongtianRiverEscortNum - _loc1_.tongtianRiverEscortNum,_loc2_.tongtianRiverRobNum - _loc1_.tongtianRiverRobNum,_loc2_.tongtianRiverHireNum - _loc1_.tongtianRiverHireNum];
         var _loc3_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc3_.push(_loc6_[_loc8_],_loc5_[_loc8_] + "    ");
            _loc8_++;
         }
         var _loc4_:Array = ["#22307B","#A93A09","#22307B","#A93A09","#22307B","#A93A09"];
         txtNum.htmlText = TipsManager.selectColors(_loc3_,_loc4_);
      }
      
      public function get hasEscortNum() : Boolean
      {
         return TTRManager.getIns().commonVo.tongtianRiverEscortNum - EveryDaySetting.getIns().tongtianRiverEscortNum > 0;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TTRManager;
import com.ywxgame.models.vo.tongtianRiver.TTRShipVo;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.Timer;
import models.GameData;
import models.managers.DateModelManager;
import models.managers.VipModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.TongtianRiverDisasterVo;
import models.vo.module.TongtianRiverEscortTargetVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class MyRewardData extends BasicView
{
   
   public function MyRewardData(param1:MovieClip)
   {
      super();
      this.x = param1.x;
      this.y = param1.y;
      param1.x = param1.y = 0;
      this.addChild(param1);
      this.propMessage = this.createPropBodyMessage(70,4,2,2,5);
      this.clear();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc7_:int = 0;
      var _loc5_:Object = null;
      var _loc9_:int = 0;
      var _loc13_:* = undefined;
      var _loc10_:PropBody = null;
      this.visible = true;
      this.removePropBodyAll(propMessage);
      var _loc2_:TTRShipVo = TTRManager.getIns().escortData;
      _loc2_.robEvents = param1.event;
      var _loc6_:TongtianRiverEscortTargetVo = Unify.vo(_loc2_.goodId,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
      var _loc3_:String = _loc2_.robEvents.length + "/" + TTRManager.getIns().commonVo.robMax;
      var _loc12_:int = 0;
      var _loc8_:int = 0;
      _loc7_ = 0;
      while(_loc7_ < _loc2_.robEvents.length)
      {
         _loc5_ = JSON.parse(_loc2_.robEvents[_loc7_]);
         _loc12_ += Math.ceil(_loc6_.moneyNum * _loc5_.spoils);
         _loc8_ += Math.ceil(_loc6_.propNum * _loc5_.spoils);
         _loc7_++;
      }
      _loc12_ = _loc6_.moneyNum - _loc12_;
      _loc8_ = _loc6_.propNum - _loc8_;
      var _loc4_:Array = [_loc6_.moneyId,_loc6_.propId];
      var _loc11_:Array = [_loc12_,_loc8_];
      _loc7_ = 0;
      while(_loc7_ < _loc4_.length)
      {
         _loc9_ = int(_loc11_[_loc7_]);
         _loc13_ = Math.ceil(_loc9_ * (VipModelManager.getIns().vipVo.tongtianRiverjingshuBate + activeScale(_loc6_)));
         _loc10_ = propMessage.propBodys[_loc7_];
         _loc10_.addPropByItemVo(new ItemVo(_loc4_[_loc7_],_loc9_));
         _loc13_ = _loc13_ == 0 ? "" : "+" + _loc13_;
         if(_loc10_.prop.propVo.name == "经书")
         {
            _loc10_.addFenShu(_loc9_ + _loc13_);
         }
         _loc7_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   private function activeScale(param1:TongtianRiverEscortTargetVo) : Number
   {
      var _loc2_:Number = 0;
      if(DateModelManager.getIns().isTimeWithinByActivityId(param1.activityId))
      {
         _loc2_ = param1.jingshuNumScale;
      }
      return _loc2_;
   }
   
   public function showReward() : void
   {
      this.visible = true;
   }
   
   public function clear() : void
   {
      this.visible = false;
   }
}

class MyEventData extends BasicView
{
   
   protected var mcBtn:McButton;
   
   protected var data:Object;
   
   public function MyEventData(param1:MovieClip, param2:Object)
   {
      super();
      this.addChild(param1);
      this.data = param2;
      mcBtn = new McButton();
      mcBtn.buttonmc = param1;
      mcBtn.isButtonModel = true;
      mcBtn.addEvent();
      mcBtn.newAddEventListener("event-over",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc8_:String = null;
      var _loc10_:int = 0;
      var _loc7_:String = null;
      var _loc6_:int = int(data.type || 1);
      var _loc4_:int = TTRManager.getIns().escortData.goodId;
      var _loc5_:TongtianRiverEscortTargetVo = Unify.vo(_loc4_,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
      var _loc9_:TongtianRiverDisasterVo = Unify.vo(_loc6_,"TongtianRiverDisaster") as TongtianRiverDisasterVo;
      var _loc3_:String = DateModelManager.getIns().getFullDateTimeHz(data.time);
      var _loc2_:Number = Number(data.spoils);
      var _loc14_:Number = Number(data.spoils);
      var _loc11_:Array = [_loc3_];
      var _loc15_:Array = _loc5_.target_subType.split(";");
      var _loc13_:Array = _loc5_.target_num.split(";");
      _loc14_ = Math.ceil(int(_loc13_[0]) * _loc2_);
      var _loc12_:String = "";
      if(_loc13_.length == 2)
      {
         _loc10_ = int(_loc13_[1]);
         _loc7_ = ItemVoManager.getIns().getPropName(_loc15_[1]);
         _loc12_ = _loc7_ + "x" + Math.ceil(_loc10_ * _loc2_);
      }
      _loc8_ = _loc9_.failDescribe;
      if(_loc9_.type == 1)
      {
         name = data.name;
         _loc11_.push(name,_loc14_,_loc12_);
      }
      else if(_loc9_.type == 2)
      {
         name = data.name;
         _loc11_.push(_loc14_,_loc12_);
      }
      else
      {
         _loc11_.push(_loc14_);
      }
      _loc8_ = ItemVoManager.getIns().getContentAndReplaces(_loc8_,_loc11_);
      TipsManager.getIns().showSimple(_loc8_,mcBtn.buttonmc);
   }
   
   override public function dispose() : void
   {
      super.dispose();
      if(mcBtn)
      {
         this.removeMcBtnEvent(mcBtn);
         mcBtn.newRemoveEventListener("event-over",onMoonHandler);
         mcBtn = null;
         data = null;
      }
   }
}

class TimeReward extends BasicView
{
   
   protected var timer:Timer;
   
   protected var startTime:Number;
   
   protected var currTime:Number;
   
   protected var endTime:Number;
   
   protected var numTime:Number;
   
   protected var txtNum:TextField;
   
   protected var btnRemove:SimpleButton;
   
   protected var btnGetReward:SimpleButton;
   
   public function TimeReward(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtNum = this.createTextField(16,10,78,23,"left",20,16777215,true,2572970);
      propMessage = this.createPropBodyMessage(0,0,1);
      mainPanel.addChild(txtNum);
      mainPanel.addChild(propMessage);
      btnRemove = this.getBtn("btn_remove");
      btnGetReward = this.getBtn("btn_getReward");
      btnRemove.addEventListener("click",onClick);
      btnGetReward.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var money:int;
      var e:MouseEvent = param1;
      if(e.currentTarget.name == "btn_remove")
      {
         money = Math.ceil(numTime / 60) * TTRManager.getIns().commonVo.removeCdTicket;
         againSure(0,Unify.tip(642,money)).backFunction = function():void
         {
            newDispatchEvent("event-click","removeCd");
         };
      }
      else
      {
         this.newDispatchEvent("event-click","getReward");
      }
   }
   
   public function setData() : void
   {
      DateModelManager.getIns().requestTime(backFun);
      this.createProp();
   }
   
   private function createProp() : void
   {
      this.removePropBodyAll(propMessage);
      var _loc1_:PropBody = propMessage.propBodys[0];
      _loc1_.addPropByItemVo(new ItemVo(TTRManager.getIns().commonVo.jingshuId,0));
      this.addPropBodyEvent(propMessage);
      propMessage.visible = false;
   }
   
   protected function backFun(param1:Object) : void
   {
      startTime = TTRManager.getIns().escortData.startTime;
      currTime = GameData.serverTime;
      endTime = TTRManager.getIns().escortData.endTime;
      this.removeTime();
      if(currTime < endTime)
      {
         timer = new Timer(1000);
         timer.addEventListener("timer",onLoop);
         timer.start();
         this.onLoop(null);
      }
      else
      {
         txtNum.text = "";
      }
      btnGetReward.visible = currTime >= endTime;
      btnRemove.visible = !btnGetReward.visible;
   }
   
   protected function onLoop(param1:Event) : void
   {
      currTime += 1000;
      numTime = (endTime - currTime) / 1000;
      var _loc2_:String = DateModelManager.getIns().getTimeFormatByNum(numTime,":",2);
      this.updateTxt(_loc2_);
      if(numTime < 0)
      {
         this.timeOver();
      }
   }
   
   private function timeOver() : void
   {
      txtNum.text = "";
      this.newDispatchEvent("TIME_OVER");
      btnGetReward.visible = true;
      btnRemove.visible = !btnGetReward.visible;
   }
   
   protected function updateTxt(param1:String) : void
   {
      txtNum.text = "剩余:" + param1;
   }
   
   protected function removeTime() : void
   {
      if(timer)
      {
         timer.removeEventListener("timer",onLoop);
         timer = null;
      }
   }
   
   override public function dispose() : void
   {
      if(btnRemove)
      {
         btnRemove.removeEventListener("click",onClick);
         btnGetReward.removeEventListener("click",onClick);
         btnRemove = btnGetReward = null;
         this.removeTime();
      }
      super.dispose();
   }
}
