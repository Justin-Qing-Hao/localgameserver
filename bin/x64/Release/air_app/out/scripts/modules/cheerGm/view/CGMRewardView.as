package modules.cheerGm.view
{
   import com.ywxgame.models.manager.CheerGmManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.vo.module.CheerVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class CGMRewardView extends BasicView
   {
      
      private var timer:Timer;
      
      private var loopNum:int = 1;
      
      private var timeNum:int = 20;
      
      private var light:MovieClip;
      
      private var items:Array = [];
      
      private var index:int = 0;
      
      private var select:int = 8;
      
      private var total:int = 12;
      
      private var txtCount:TextField;
      
      private var count:int = 0;
      
      private var btnStart:McMoreButton;
      
      private var addValue:int;
      
      public function CGMRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         light = this.getMovieClip("itemLight");
         this.createItem();
         timer = new Timer(timeNum,0);
         timer.addEventListener("timer",onTimer);
         txtCount = this.createTextField(176,335,147,22,"center");
         btnStart = this.createMcMoreButton("btn_start");
         this.createTitleText(166,236,167,"",586,"center",13);
         this.updateCount();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var type:int;
         var e:MoonEvent = param1;
         var send:* = function():void
         {
            newDispatchEvent("event-click",type);
         };
         var str:String = Unify.getBagEmptyTips(CheerGmManager.getIns().helperVo.emptyCount);
         if(str != "")
         {
            alert(0,str);
            return;
         }
         type = 0;
         if(btnStart.currentPage == 0)
         {
            send();
         }
         else
         {
            type = 1;
            againSure(0,"确定花费" + CheerGmManager.getIns().helperVo.ticketAgain + "点券赠送吗？").backFunction = send;
         }
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:IconLoad = null;
         var _loc3_:CheerVo = null;
         _loc4_ = 1;
         while(_loc4_ <= total)
         {
            _loc2_ = this.getMc("item" + _loc4_);
            items.push(_loc2_);
            _loc1_ = new IconLoad();
            _loc3_ = Unify.vo(_loc4_,"Cheer") as CheerVo;
            _loc1_.load(_loc1_.getIconUrlByType("cheer",_loc3_.icon));
            _loc1_.x = _loc1_.y = 6.5;
            _loc2_.addChild(_loc1_);
            _loc4_++;
         }
      }
      
      public function start(param1:Object) : void
      {
         this.loopNum = 1;
         this.index = 0;
         this.updateTime();
         this.addChild(light);
         this.setLightPos();
         this.select = int(param1.cheerId) - 1;
         if(param1.eventType == 0)
         {
            addValue = param1.addCheerVal;
         }
         else
         {
            addValue = 0;
         }
         timer.start();
         this.addCover();
      }
      
      private function setLightPos() : void
      {
         var _loc1_:MovieClip = this.items[this.index];
         this.light.x = _loc1_.x;
         this.light.y = _loc1_.y;
         if(this.loopNum == 6)
         {
            if(this.index == this.select)
            {
               timer.stop();
               this.newDispatchEvent("complete");
               this.removeCover();
            }
         }
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         this.index++;
         if(this.index == total)
         {
            this.index = 0;
            this.updateTime();
         }
         this.setLightPos();
      }
      
      protected function updateTime() : void
      {
         timer.delay = timeNum * loopNum;
         this.loopNum++;
      }
      
      public function updateCount() : void
      {
         count = CheerGmManager.getIns().helperVo.freeNum - EveryDaySetting.getIns().cheerFreeNum;
         count = count > 0 ? count : 0;
         txtCount.text = "今日剩余免费次数：" + count;
         this.btnStart.currentPage = count > 0 ? 0 : 1;
      }
      
      public function get addText() : TextField
      {
         var _loc1_:* = null;
         if(addValue > 0)
         {
            return this.createTitleText(448,392,38,"+" + addValue,0,"center",20,16711680);
         }
         return null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

