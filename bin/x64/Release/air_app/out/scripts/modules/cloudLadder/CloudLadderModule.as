package modules.cloudLadder
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.vo.module.CloudLadderHelpVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.cloudLadder.model.CLDataVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.view.CLCloud;
   import modules.utils.ModuleRole;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class CloudLadderModule extends BasicModule
   {
      
      private var role:ModuleRole;
      
      private var cloud:CLCloud;
      
      private var isPlay:Boolean;
      
      private var numLadder:int = -1;
      
      private var numRemain:int = 0;
      
      private var txtLadder:TextField;
      
      private var txtRemain:TextField;
      
      private var diceView:DiceView;
      
      private var numStep:int = 0;
      
      private var pointLadder:Point;
      
      private var stone:MovieClip;
      
      private var helpVo:CloudLadderHelpVo;
      
      private var distance:int = 100;
      
      private var distanceTop:int = 150;
      
      private var datas:Array;
      
      private var index:int = 0;
      
      private var dataVo:CLDataVo;
      
      private var sign:int = 1;
      
      public var isFree:Boolean;
      
      public function CloudLadderModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         helpVo = CloudLadderProxy.helpVo;
         stone = mainPanel["stone"];
         diceView = new DiceView(this.moduleName);
         diceView.newAddEventListener("change",onChange);
         this.txtLadder = this.createTextField(680,245,187,27,"center",20,16774312,true);
         this.txtRemain = this.createTextField(650,488,96,23,"center",16,16776960,true);
         this.createTitleText(805,488,89,"花费" + helpVo.assignPointTicket + "点券",0,"center",16,16776960,true);
         this.createTitleText(685,556,192,"",435,"center",18,0);
         var _loc1_:TextField = TextManager.createTextMultiline(633,127,282,120,18,0);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(438);
         this.addChild(_loc1_);
         updateText();
         setSaiziAnimation(false);
         mainPanel.saiziAnimation.addFrameScript(mainPanel.saiziAnimation.totalFrames - 1,stopAnimation);
      }
      
      public function startHandler(param1:Object) : void
      {
         isFree = false;
         datas = param1 as Array;
         index = 0;
         initNextData();
      }
      
      public function initNextData() : void
      {
         if(datas)
         {
            if(index < datas.length)
            {
               sign = 1;
               dataVo = datas[index];
               this.startAnimation();
               index = index + 1;
            }
         }
      }
      
      public function updateFree() : void
      {
         isFree = true;
         this.txtRemain.text = "免费再来一次";
         buttonIsGray(getBtn("btn1"),false);
      }
      
      private function startAnimation() : void
      {
         setSaiziAnimation(true);
      }
      
      private function stopAnimation() : void
      {
         var _loc1_:int = dataVo.point;
         setSaiziAnimation(false);
         mainPanel.saizi.gotoAndStop(_loc1_);
         this.updatePoint();
         this.numStep = _loc1_;
         this.start();
      }
      
      private function setSaiziAnimation(param1:Boolean) : void
      {
         mainPanel.saiziAnimation.visible = param1;
         mainPanel.saizi.visible = !param1;
         if(param1 == true)
         {
            mainPanel.saiziAnimation.gotoAndPlay(1);
         }
         else
         {
            mainPanel.saiziAnimation.gotoAndStop(1);
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         this.newDispatchEvent("change",_loc2_);
      }
      
      private function start() : void
      {
         this.isPlay = true;
         this.addCover();
      }
      
      private function updateText() : void
      {
         numRemain = helpVo.dayFreeCount - EveryDaySetting.getIns().cloudLadderCount;
         numRemain = numRemain < 0 ? 0 : numRemain;
         var _loc1_:int = this.numLadder + 1;
         this.txtLadder.htmlText = "当前位置第 " + TipsManager.selectColor(String(_loc1_),"#FFFF00") + " 格";
         this.txtRemain.text = "今日剩余：" + numRemain;
         buttonIsGray(getBtn("btn1"),numRemain == 0);
      }
      
      private function updateLadder() : void
      {
         this.numLadder += sign;
         if(this.numLadder >= helpVo.maxCount - 1)
         {
            this.removeEventListener("enterFrame",onLoop);
            this.over();
         }
         this.updatePoint();
         this.updateText();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         cloud = new CLCloud(this.moduleName);
         this.addChild(cloud);
         role = new ModuleRole();
         role.newAddEventListener("complete",onComplete);
         this.addChild(role);
         role.x = 355;
         role.y = 535;
         if(CloudLadderProxy.cloudLadder.hasOwnProperty("pos"))
         {
            this.numLadder = CloudLadderProxy.cloudLadder.pos - 1;
            this.updateText();
            pointLadder = cloud.getItemPoint(this.numLadder);
            role.x = pointLadder.x;
            role.y = pointLadder.y;
            _loc2_ = pointLadder.x - role.x;
            role.scaleX = _loc2_ > 0 ? 1 : -1;
            _loc4_ = 590 - distance;
            if(role.y < _loc4_)
            {
               _loc3_ = _loc4_ - role.y;
               if(endPoint.y + _loc3_ > distanceTop)
               {
                  _loc3_ = distanceTop - endPoint.y;
               }
               this.moveY(_loc3_);
               this.moveY(0);
            }
            if(this.numLadder == helpVo.maxCount - 1)
            {
               pointLadder = cloud.getItemPoint(this.numLadder);
               role.x = pointLadder.x;
               role.y = pointLadder.y;
            }
            if(CloudLadderProxy.cloudLadder.event == 1)
            {
               updateFree();
            }
         }
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         this.addEventListener("enterFrame",onLoop);
      }
      
      private function get endPoint() : Point
      {
         return cloud.getItemPoint(helpVo.maxCount - 1);
      }
      
      protected function updatePoint() : void
      {
         var _loc1_:int = this.numLadder + sign;
         trace("index=" + _loc1_);
         pointLadder = cloud.getItemPoint(_loc1_);
      }
      
      protected function onLoop(param1:Event) : void
      {
         var dx:Number;
         var dy:Number;
         var dist:Number;
         var speedx:Number;
         var speedy:Number;
         var sy:Number;
         var e:Event = param1;
         if(isPlay)
         {
            if(this.numStep > 0)
            {
               role.jumpUp();
               dx = pointLadder.x - role.x;
               dy = pointLadder.y - role.y - 30;
               dist = Math.sqrt(dx * dx + dy * dy);
               speedx = dx / 5;
               speedy = dy / 5;
               role.x += speedx;
               role.y += speedy;
               role.scaleX = dx > 0 ? 1 : -1;
               if(dist < 10)
               {
                  role.x = pointLadder.x;
                  role.y = pointLadder.y;
                  role.idle();
                  this.numStep--;
                  this.isPlay = false;
                  this.updateLadder();
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        isPlay = true;
                     };
                  })(),200);
               }
               if(role.y < 590 / 2)
               {
                  sy = -1 * speedy;
                  if(endPoint.y < distanceTop)
                  {
                     this.moveY(sy);
                  }
               }
            }
            else if(role.y < 590 - distance)
            {
               sy = 5;
               if(endPoint.y < distanceTop)
               {
                  this.moveY(sy);
               }
            }
            else
            {
               this.over();
            }
            if(endPoint.y >= distanceTop)
            {
               if(this.numStep == 0 && this.isPlay)
               {
                  this.over();
               }
            }
         }
      }
      
      private function over() : void
      {
         this.isPlay = false;
         this.removeCover();
         this.newDispatchEvent("update",dataVo);
         if(dataVo.endPos == helpVo.maxCount)
         {
            alert(442);
         }
      }
      
      private function moveY(param1:Number) : void
      {
         role.y += param1;
         cloud.moveY(param1);
         this.updatePoint();
         if(stone.y < 590)
         {
            stone.y += param1;
         }
      }
      
      public function openDiceView() : void
      {
         this.addChild(diceView);
      }
      
      public function get remain() : int
      {
         return numRemain;
      }
      
      public function get vo() : CLDataVo
      {
         return dataVo;
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("enterFrame",onLoop);
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import modules.basic.BasicView;
import modules.cloudLadder.model.CloudLadderProxy;
import org.moon.sun.McTabBar;

class DiceView extends BasicView
{
   
   private var tabbar:McTabBar;
   
   public function DiceView(param1:String)
   {
      var _loc3_:int = 0;
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("diceSelect");
      var _loc2_:Array = [];
      _loc3_ = 1;
      while(_loc3_ <= 6)
      {
         _loc2_.push("btn" + _loc3_);
         _loc3_++;
      }
      this.tabbar = this.getMcTabBar(_loc2_);
      this.tabbar.tabbarIndex = 5;
      this.getBtn("btn_sure").addEventListener("click",onClick);
      this.getBtn("btn_cancel").addEventListener("click",onClick);
      this.createTitleText(302,218,335,"你确定花费" + CloudLadderProxy.helpVo.assignPointTicket + "点券购买指定骰子吗？");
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
