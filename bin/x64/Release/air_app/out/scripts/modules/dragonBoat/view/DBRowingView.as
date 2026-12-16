package modules.dragonBoat.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import models.GameData;
   import models.vo.module.DragonBoatGroupVo;
   import models.vo.module.DragonBoatItemVo;
   import models.vo.module.DragonBoatVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   
   public class DBRowingView extends BasicView
   {
      
      private var loopBg:LoopBg;
      
      private var speed:Number = 0;
      
      private var minY:Number = 280;
      
      private var maxY:Number = 590;
      
      private var propDis:int;
      
      private var boatVo:DragonBoatVo;
      
      private var perRices:Array;
      
      private var groups:Array = [];
      
      private var groupContainer:MovieClip;
      
      private var groupItems:Array = [];
      
      private var probabilityAll:Number = 0;
      
      private var groupTime:Number;
      
      private var distance:int = 0;
      
      private var meter:int = 0;
      
      private var propNum:int = 0;
      
      private var txtMater:TextField;
      
      private var txtProp:TextField;
      
      private var txtTime:TextField;
      
      public var boat:MovieClip;
      
      public var drum:MovieClip;
      
      private var endPanel:MovieClip;
      
      private var txtEndScore:TextField;
      
      private var nextDis:int = 0;
      
      private var disCount:int = 5;
      
      private var downCount:MovieClip;
      
      public function DBRowingView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rowingPanel");
         endPanel = getMovieClip("showPanel");
         super.render();
         this.initData();
         this.txtTime = this.createTextField(428,2,83,32,"center",24,16777215,true);
         this.txtMater = this.createTextField(346,44,107,27,"left",20,16776960);
         this.txtProp = this.createTextField(492,44,107,27,"left",20,16776960);
         txtEndScore = TextManager.createTextField(265,283,409,28,"center",20,16777164);
         endPanel.addChild(txtEndScore);
         loopBg = new LoopBg(this.moduleName,this);
         loopBg.speedFront = boatVo.boatSpeed;
         mainPanel.bg.addChild(loopBg);
         boat = mainPanel.boat;
         boat.gotoAndStop(Unify.getRoleFrame(userVo.charId));
         drum = mainPanel.drum;
         drum.gotoAndStop("s0");
         groupContainer = mainPanel.groupContainer;
         downCount = mainPanel["downCount"];
         downCount.addFrameScript(downCount.totalFrames - 1,startGame);
         downCount.gotoAndStop(1);
      }
      
      public function start() : void
      {
         downCount.play();
         this.boat.mc.stop();
         this.distance = 0;
         this.meter = 0;
         this.updateMater();
         this.txtTime.text = "00:00";
      }
      
      private function startGame() : void
      {
         downCount.gotoAndStop(1);
         this.boat.mc.play();
         GameData.stage.addEventListener("keyDown",onKeyDown);
         GameData.stage.addEventListener("keyUp",onKeyDown);
         GameData.stage.addEventListener("enterFrame",onLoop);
         this.nextGroup();
         var _loc1_:ITime = TimeFactory.getIns().createTime(this.name);
         _loc1_.showNum = 2;
         _loc1_.setBackFunction(updateTime);
         _loc1_.setTimeStart(boatVo.totalTime);
      }
      
      public function over() : void
      {
         this.speed = 0;
         this.removeEvent();
         this.loopBg.over();
         this.drum.gotoAndStop("s0");
         this.boat.mc.gotoAndStop(1);
         this.newDispatchEvent("complete",meter);
      }
      
      private function updateTime(param1:Object) : void
      {
         this.txtTime.text = param1.show;
         if(param1.value == 0)
         {
            this.over();
         }
      }
      
      private function removeEvent() : void
      {
         GameData.stage.removeEventListener("keyDown",onKeyDown);
         GameData.stage.removeEventListener("keyUp",onKeyDown);
         GameData.stage.removeEventListener("enterFrame",onLoop);
         TimeFactory.getIns().removeTime(this.name);
      }
      
      protected function initData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:DragonBoatGroupVo = null;
         propDis = (maxY - minY) / disCount;
         boatVo = ItemVoManager.getIns().getConfigVoById(1,"DragonBoat") as DragonBoatVo;
         groups = ItemVoManager.getIns().getConfigVosByKey("DragonBoatGroup");
         perRices = Unify.getItemIdByString(boatVo.perRice);
         _loc2_ = 0;
         while(_loc2_ < groups.length)
         {
            _loc1_ = groups[_loc2_];
            probabilityAll += _loc1_.probability;
            _loc2_++;
         }
      }
      
      public function nextGroup() : void
      {
         var _loc1_:Number = boatVo.groupTime[0];
         var _loc2_:Number = boatVo.groupTime[1] - _loc1_;
         groupTime = _loc1_ + Math.random() * _loc2_;
         this.showGroup();
      }
      
      protected function showGroup() : void
      {
         var _loc3_:int = 0;
         var _loc2_:DragonBoatGroupVo = null;
         var _loc1_:Number = Math.random();
         _loc1_ *= probabilityAll;
         _loc3_ = 0;
         while(_loc3_ < groups.length)
         {
            _loc2_ = groups[_loc3_];
            if(_loc1_ <= _loc2_.probability)
            {
               this.addGroup(_loc2_);
               break;
            }
            _loc1_ -= _loc2_.probability;
            _loc3_++;
         }
      }
      
      private function addGroup(param1:DragonBoatGroupVo) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:DragonBoatItemVo = null;
         var _loc3_:MovieClip = null;
         var _loc6_:Array = [param1.pos1,param1.pos2,param1.pos3,param1.pos4,param1.pos5];
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc2_ = int(_loc6_[_loc5_]);
            if(_loc2_ > 0)
            {
               _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"DragonBoatItem") as DragonBoatItemVo;
               _loc3_ = this.getMovieClip("mass" + _loc4_.resourceId);
               _loc3_.vo = _loc4_;
               _loc3_.x = 940 + Math.random() * 50;
               _loc3_.y = minY - 30 + _loc5_ * propDis;
               groupContainer.addChild(_loc3_);
               groupItems.push(_loc3_);
            }
            _loc5_++;
         }
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.type == "keyDown")
         {
            if(param1.keyCode == 38 || param1.keyCode == 87)
            {
               this.speed = -boatVo.UpSpeed * loopBg.buffEffectY;
            }
            else if(param1.keyCode == 40 || param1.keyCode == 83)
            {
               this.speed = boatVo.UpSpeed * loopBg.buffEffectY;
            }
         }
         else
         {
            this.speed = 0;
         }
      }
      
      public function onLoop(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:GlowFilter = null;
         var _loc5_:int = this.boat.y + this.boat.height;
         if(_loc5_ > this.minY && this.speed < 0)
         {
            this.boat.y += this.speed;
         }
         else if(_loc5_ < this.maxY && this.speed > 0)
         {
            this.boat.y += this.speed;
         }
         this.loopBg.onLoop();
         _loc4_ = 0;
         while(_loc4_ < groupItems.length)
         {
            _loc3_ = groupItems[_loc4_];
            _loc3_.x -= loopBg.waterSpeed;
            if(_loc3_.x < -_loc3_.width)
            {
               groupContainer.removeChild(_loc3_);
               groupItems.splice(_loc4_,1);
               _loc4_--;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < groupItems.length)
         {
            _loc3_ = groupItems[_loc4_];
            if(boat.hit.hitTestObject(_loc3_))
            {
               _loc3_.alpha = 0.4;
               if(!loopBg.goodBuff)
               {
                  loopBg.speedBuff = _loc3_.vo.buffEffect;
                  loopBg.buffEffectY = _loc3_.vo.buffEffectY;
                  if(_loc3_.vo.id == 5)
                  {
                     loopBg.goodBuff = true;
                     loopBg.buffEffectY = 1;
                     _loc2_ = new GlowFilter(16776960);
                     boat.filters = [_loc2_];
                  }
                  if(_loc3_.vo.effectType == 3)
                  {
                     drum.gotoAndPlay("s" + _loc3_.vo.id);
                  }
                  else
                  {
                     drum.gotoAndStop("s0");
                  }
                  if(_loc3_.vo.buffEffect > 1)
                  {
                     _loc3_.x = -200;
                  }
                  loopBg.setTime(_loc3_.vo.continueTime);
                  break;
               }
               if(_loc3_.vo.id == 2 || _loc3_.vo.id == 5)
               {
                  loopBg.initData();
                  loopBg.speedBuff = _loc3_.vo.buffEffect;
                  loopBg.buffEffectY = _loc3_.vo.buffEffectY;
                  if(_loc3_.vo.id == 5)
                  {
                     loopBg.goodBuff = true;
                     _loc2_ = new GlowFilter(16776960);
                     boat.filters = [_loc2_];
                  }
                  _loc3_.x = -200;
                  drum.gotoAndPlay("s" + _loc3_.vo.id);
                  loopBg.setTime(_loc3_.vo.continueTime);
                  break;
               }
            }
            else
            {
               _loc3_.alpha = 1;
            }
            _loc4_++;
         }
         this.distance += loopBg.waterSpeed;
         this.meter = this.distance / boatVo.perMeter;
         if(this.meter > boatVo.meterMax)
         {
            this.meter = boatVo.meterMax;
         }
         this.updateMater();
         this.nextDis += loopBg.waterSpeed;
         if(this.nextDis > groupTime)
         {
            this.nextGroup();
            this.nextDis = 0;
         }
      }
      
      private function updateMater() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         this.txtMater.text = "进程：" + meter + "米";
         var _loc2_:int = int(perRices.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = int(perRices[_loc3_]);
            if(meter < _loc1_)
            {
               propNum = int(perRices[_loc3_ - 1]);
               this.txtProp.text = "粽子：" + propNum + "个";
               break;
            }
            _loc3_ += 2;
         }
      }
      
      public function createEnd() : void
      {
         this.addChild(endPanel);
         txtEndScore.text = "个人进程：" + meter + "米\t\t粽子x" + propNum;
         endPanel.btn.addEventListener("click",onGameOver);
      }
      
      private function onGameOver(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         this.removeFromParent();
         this.removeChild(endPanel);
         _loc3_ = 0;
         while(_loc3_ < groupItems.length)
         {
            _loc2_ = groupItems[_loc3_];
            groupContainer.removeChild(_loc2_);
            _loc3_++;
         }
         this.groupItems.length = 0;
      }
      
      override public function dispose() : void
      {
         if(this.loopBg)
         {
            this.removeEvent();
            this.loopBg.removeFromParent(true);
            this.loopBg = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import modules.basic.BasicView;
import modules.dragonBoat.view.DBRowingView;

class LoopBg extends BasicView
{
   
   private var time:Number;
   
   private var bgFronts:Array = [];
   
   private var myFather:DBRowingView;
   
   public var speedFront:Number = 2;
   
   public var speedBuff:Number = 1;
   
   public var buffEffectY:Number = 1;
   
   public var goodBuff:Boolean = false;
   
   public function LoopBg(param1:String, param2:DBRowingView)
   {
      var _loc4_:int = 0;
      var _loc3_:MovieClip = null;
      super();
      this.moduleName = param1;
      this.myFather = param2;
      _loc4_ = 0;
      while(_loc4_ < 2)
      {
         _loc3_ = this.getMovieClip("bgFront");
         this.addChild(_loc3_);
         _loc3_.x = _loc4_ * _loc3_.width;
         bgFronts.push(_loc3_);
         _loc4_++;
      }
   }
   
   public function get waterSpeed() : Number
   {
      return speedFront * speedBuff;
   }
   
   public function setTime(param1:Number) : void
   {
      clearTimeout(time);
      time = setTimeout(initData,param1 * 1000);
   }
   
   public function initData() : void
   {
      speedBuff = 1;
      buffEffectY = 1;
      goodBuff = false;
      myFather.drum.gotoAndStop("s0");
      myFather.boat.filters = null;
   }
   
   public function onLoop() : void
   {
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc1_:MovieClip = null;
      _loc3_ = 0;
      while(_loc3_ < bgFronts.length)
      {
         _loc2_ = bgFronts[_loc3_];
         _loc2_.x -= waterSpeed;
         if(_loc2_.x <= -_loc2_.width)
         {
            _loc1_ = _loc2_ == bgFronts[0] ? bgFronts[1] : bgFronts[0];
            _loc2_.x = _loc1_.x + _loc1_.width;
            _loc2_.x -= waterSpeed;
         }
         _loc3_++;
      }
   }
   
   public function over() : void
   {
      if(time > 0)
      {
         clearTimeout(time);
         time = -1;
      }
      this.initData();
   }
   
   override public function dispose() : void
   {
      this.over();
      super.dispose();
   }
}
