package modules.game45.view
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.Game45Manager;
   import com.ywxgame.models.manager.TaskManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   
   public class GameControlView extends BasicView
   {
      
      private var mapView:GameCreateMapView;
      
      private var mapContainer:MovieClip;
      
      private var saizi:MovieClip;
      
      private var saiziAnimation:MovieClip;
      
      private var saiziEnd:MovieClip;
      
      private var currNum:int = 0;
      
      private var diceView:DiceView;
      
      private var txtTicket:TextField;
      
      private var txtSaizi:TextField;
      
      private var txtZhenzhu:TextField;
      
      private var txtLongzhu:TextField;
      
      private var currData:Object;
      
      private var markBlack:Sprite;
      
      private var txtLog:TextField;
      
      public function GameControlView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gameControl");
         super.render();
         mapContainer = this.getMc("mapContainer");
         mapView = new GameCreateMapView(this.moduleName);
         mapContainer.addChild(mapView);
         mapView.newAddEventListener("complete",onWalkComplete);
         txtTicket = this.createTextField(22,557,100,23,"left",16,16776960);
         txtSaizi = this.createTextField(157,557,100,23,"left",16,16776960);
         txtSaizi.name = "txtSaizi";
         txtZhenzhu = this.createTextField(293,557,100,23,"left",16,16776960);
         txtZhenzhu.name = "txtZhenzhu";
         txtLongzhu = this.createTextField(430,557,100,23,"left",16,16776960);
         txtLongzhu.name = "txtLonfzhu";
         mainPanel.addChild(txtSaizi);
         mainPanel.addChild(txtZhenzhu);
         mainPanel.addChild(txtLongzhu);
         txtLog = this.createTextField(0,0,100,23,"left",16,16777215);
         saizi = this.addMovieClip("saizi");
         saizi.x = 855;
         saizi.y = 69;
         saiziAnimation = saizi.saiziAnimation;
         saiziEnd = saizi.saiziEnd;
         this.hideSaiziAndGo();
         this.createDiceView();
         this.updateMoney();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(959);
         help.displayEvent(txtSaizi.name,953);
         help.displayEvent(txtZhenzhu.name,954);
         help.displayEvent(txtLongzhu.name,954);
         help.displayEvent("btn_start",955);
         help.displayEvent("btn_start_gold",956);
         markBlack = BasicUI.getRect(1000,1000,0);
         this.showLog();
         this.updateRed();
      }
      
      private function hideSaiziAndGo() : void
      {
         saiziAnimation.visible = false;
         saiziEnd.visible = false;
         if(this.currNum > 0)
         {
            mapView.setIndex(this.currNum);
         }
      }
      
      private function createDiceView() : void
      {
         diceView = new DiceView(this.moduleName);
         diceView.newAddEventListener("change",onDiceView);
      }
      
      private function onDiceView(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      private function showLog() : void
      {
         if(GameData.gmLevel == 3)
         {
            txtLog.text = Game45Manager.getIns().log();
         }
      }
      
      public function setPos(param1:int) : void
      {
         var self:*;
         var frame:int;
         var v:int = param1;
         this.currNum = v;
         this.addCover(-1);
         self = this;
         frame = saiziAnimation.totalFrames - 1;
         saiziAnimation.visible = true;
         saiziAnimation.gotoAndPlay(1);
         saiziAnimation.addFrameScript(frame,function():void
         {
            saiziAnimation.visible = false;
            saiziAnimation.stop();
            saiziEnd.visible = true;
            saiziEnd.gotoAndStop(self.currNum);
            setTimeout(self.hideSaiziAndGo,500);
         });
         this.showLog();
      }
      
      protected function showReward() : void
      {
         var _loc1_:RequestProxy = null;
         if(this.currData.give && this.currData.give.length > 0)
         {
            _loc1_ = new RequestProxy();
            _loc1_.updateSaveData(this.currData);
            this.updateMoney();
         }
      }
      
      protected function onWalkComplete(param1:MoonEvent) : void
      {
         var time:int;
         var e:MoonEvent = param1;
         this.removeCover();
         this.showReward();
         switch(this.currData.event)
         {
            case 1:
               this.alert(0,"好运气");
               this.startGo();
               break;
            case 2:
               this.newDispatchEvent("event-click",2);
               break;
            case 99:
               addChild(markBlack);
               markBlack.alpha = 0;
               time = 1;
               TweenMax.to(markBlack,time,{
                  "alpha":1,
                  "onComplete":(function():*
                  {
                     var onCom:Function;
                     return onCom = function():void
                     {
                        goNextMap();
                     };
                  })()
               });
               TweenMax.to(markBlack,time,{
                  "alpha":0,
                  "delay":time,
                  "onComplete":(function():*
                  {
                     var onCom:Function;
                     return onCom = function():void
                     {
                        removeChild(markBlack);
                        showReward();
                     };
                  })()
               });
         }
      }
      
      public function updateMoney() : void
      {
         txtTicket.text = Unify.getNameAndMoney(1);
         txtSaizi.text = Unify.getNameAndMoney(101048051);
         txtZhenzhu.text = Unify.getNameAndMoney(101022041);
         txtLongzhu.text = Unify.getNameAndMoney(101022042);
      }
      
      public function addDiceView() : void
      {
         this.addChild(diceView);
      }
      
      public function startGo() : void
      {
         if(Game45Manager.getIns().hasNext())
         {
            this.currData = Game45Manager.getIns().getNext();
            this.setPos(this.currData.point);
         }
      }
      
      public function goNextMap() : void
      {
         if(Game45Manager.getIns().hasNext())
         {
            this.currData = Game45Manager.getIns().getNext();
            mapView.setData(Unify.vos("DragonTreasureMap_" + this.currData.map));
            mapView.initRole();
            this.showLog();
         }
      }
      
      public function updateRed() : void
      {
         this.getMc("red").visible = TaskManager.getIns().checkGame45TaskComplete();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(mapView)
         {
            mapView.dispose();
            mapView = null;
         }
      }
   }
}

import com.ywxgame.models.manager.Game45Manager;
import flash.events.MouseEvent;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.sun.McTabBar;

class DiceView extends BasicView
{
   
   private var tabbar:McTabBar;
   
   public function DiceView(param1:String)
   {
      var _loc5_:int = 0;
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("diceSelect");
      var _loc4_:Array = [];
      _loc5_ = 1;
      while(_loc5_ <= 6)
      {
         _loc4_.push("btn" + _loc5_);
         _loc5_++;
      }
      this.tabbar = this.getMcTabBar(_loc4_);
      this.tabbar.tabbarIndex = 5;
      this.getBtn("btn_sure").addEventListener("click",onClick);
      this.getBtn("btn_cancel").addEventListener("click",onClick);
      var _loc3_:int = Game45Manager.getIns().helpVo.assignPointTicket;
      var _loc2_:String = Unify.tip(957,_loc3_);
      this.createTitleText(302,210,335,_loc2_);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget.name == "btn_sure")
      {
         this.newDispatchEvent("change",this.tabbar.tabbarIndex + 1);
      }
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn_sure").removeEventListener("click",onClick);
      this.getBtn("btn_cancel").removeEventListener("click",onClick);
      super.dispose();
   }
}
