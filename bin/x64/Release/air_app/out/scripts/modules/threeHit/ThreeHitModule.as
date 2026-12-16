package modules.threeHit
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import com.ywxgame.models.manager.EveryDayActivity;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import localthreehit.ThreeHitBridge;
   import models.proxys.RequestProxy;
   import models.vo.module.ThreeHitEnergyVo;
   import models.vo.module.ThreeHitHelperVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.IconLoad;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.time.TimeFactory;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class ThreeHitModule extends BasicModule
   {
      
      private var progress:McProgressBar;
      
      private var txtTime:TextField;
      
      private var txtStep:TextField;
      
      private var txtBestScore:TextField;
      
      private var txtCurrScore:TextField;
      
      private var txtNumber:TextField;
      
      private var txtHp:TextField;
      
      private var items:Array = [[],[],[]];
      
      private var iconMcs:Array = [];
      
      public var helpVo:ThreeHitHelperVo;
      
      private var log:Array;
      
      private var selects:Array = [];
      
      private var currStep:int = 0;
      
      private var scoreCurr:int = 0;
      
      private var speedTime:Number = 0.5;
      
      private var role:MovieClip;
      
      private var boss:MovieClip;
      
      private var bossIndex:int = 0;
      
      private var gameData:Object;
      
      private var mcBtns:Array = [];
      
      public var isPlay:Boolean;
      
      private var effect:MovieClip;
      
      private var btnStart:McMoreButton;
      
      public var playAniTime:int = 2;
      
      public var proxy:RequestProxy;
      
      private var numHp:MovieClip;
      
      private var numCom:NumberCom;
      
      private var isPlayGameOver:Boolean;
      
      public function ThreeHitModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         role = mainPanel["role"];
         boss = mainPanel["boss"];
         btnStart = this.createMcMoreButton("btnStart");
         helpVo = Unify.vo(1,"ThreeHitHelper");
         txtTime = this.createTextField(756,185,62,25,"center",18,4711952);
         txtStep = this.createTextField(756,254,62,25,"center",18,4711952);
         txtBestScore = this.createTextField(197,268,72,25,"center",18,16434183);
         txtCurrScore = this.createTextField(680,268,72,25,"center",18,16747008);
         txtNumber = this.createTextField(339,517,25,25,"center",18,16747008);
         this.createTitleText(596,517,206,"本地进度按存档保存",0,"center",18,16777215);
         initText();
         initNumCom();
         progress = this.getMcProgress(this.getMc("progress"));
         progress.goFrame(1);
         propMessage = this.createPropBodyMessage(178,314,27,9,6,6);
         this.initMap();
         this.updateBossHp();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1212);
         effect = this.getMc("effect");
         this.addChild(effect);
         this.addBtnEvent();
         ThreeHitBridge.panel(this.mainPanel);
         ThreeHitBridge.refresh(this);
      }
      
      private function initNumCom() : void
      {
         numHp = this.getMc("numHp");
         numHp.alpha = 0;
         numCom = new NumberCom();
         numCom.x = 80;
         numCom.y = 21;
         numHp.addChild(numCom);
      }
      
      private function testGame() : void
      {
         gameData = {"score":490};
         playBossHp();
         setTimeout(function():void
         {
            gameData = {"score":590};
            playBossHp();
         },3000);
      }
      
      protected function initMap() : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc1_:IconLoad = null;
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         _loc6_ = 0;
         while(_loc6_ < iconMcs.length)
         {
            _loc3_ = iconMcs[_loc6_];
            _loc3_.removeEventListener("click",onClick);
            _loc3_.parent.removeChild(_loc3_);
            _loc6_++;
         }
         items = [[],[],[]];
         iconMcs = [];
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc1_ = new IconLoad();
            _loc3_ = new MovieClip();
            _loc3_.icon = _loc1_;
            _loc1_.x = _loc1_.y = -25;
            _loc3_.addChild(_loc1_);
            _loc2_ = propMessage.propBodys[_loc6_];
            propMessage.addChild(_loc3_);
            _loc3_.x = _loc2_.x + 30;
            _loc3_.y = _loc2_.y + 30;
            _loc3_.ox = _loc3_.x;
            _loc3_.oy = _loc3_.y;
            _loc4_ = 2 - Math.floor(_loc6_ / 9);
            _loc3_.pos = {
               "x":_loc6_ % 9,
               "y":_loc4_
            };
            _loc5_ = this.getMovieClip("lightEffect");
            _loc5_.x = _loc5_.y = -60;
            _loc3_.light = _loc5_;
            _loc3_.addChild(_loc5_);
            items[_loc4_].push(_loc3_);
            _loc3_.addEventListener("click",onClick);
            iconMcs.push(_loc3_);
            _loc6_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{"type":btnStart.currentPage});
      }
      
      public function onClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc4_:Object = null;
         if(!isPlay)
         {
            return;
         }
         var _loc5_:MovieClip = param1.currentTarget as MovieClip;
         if(selects.indexOf(_loc5_) == -1)
         {
            selects.push(_loc5_);
            Unify.addGlowFilter(_loc5_);
            if(selects.length == 2)
            {
               this.addCover(5);
               _loc3_ = selects[0];
               _loc2_ = selects[1];
               _loc3_.filters = _loc2_.filters = null;
               TweenMax.to(_loc3_,speedTime / 2,{
                  "x":_loc2_.x,
                  "y":_loc2_.y
               });
               TweenMax.to(_loc2_,speedTime / 2,{
                  "x":_loc3_.x,
                  "y":_loc3_.y
               });
               this.newDispatchEvent("change",{
                  "oldPos":_loc3_.pos,
                  "newPos":_loc2_.pos
               });
               _loc4_ = _loc3_.pos;
               _loc3_.pos = _loc2_.pos;
               _loc2_.pos = _loc4_;
               _loc4_ = {
                  "ox":_loc3_.ox,
                  "oy":_loc3_.oy
               };
               _loc3_.ox = _loc2_.ox;
               _loc3_.oy = _loc2_.oy;
               _loc2_.ox = _loc4_.ox;
               _loc2_.oy = _loc4_.oy;
            }
         }
         else
         {
            selects.length = 0;
            _loc5_.filters = null;
         }
      }
      
      public function clearData() : void
      {
         btnStart.buttonIsEnabled(true);
         this.initMap();
      }
      
      public function initText() : void
      {
         txtTime.text = ThreeHitBridge.timeText(this.gameData,helpVo.time);
         txtStep.text = "0";
         txtBestScore.text = "0";
         txtCurrScore.text = "0";
         txtNumber.text = "0";
         updateText();
      }
      
      public function updateBtn() : void
      {
         var _loc1_:int = helpVo.challengeNum - (EveryDayActivity.getIns().eliminateAct.count || 0);
         _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
         txtNumber.text = String(_loc1_);
         btnStart.gotoBtn(_loc1_ > 0 ? 0 : 1);
         ThreeHitBridge.buttons(this.btnStart,this.txtNumber);
      }
      
      public function updateText() : void
      {
         var _loc1_:int = helpVo.round - currStep;
         txtStep.text = String(_loc1_);
         txtCurrScore.text = String(scoreCurr);
         var _loc2_:int = int(EveryDayActivity.getIns().eliminateAct.maxHite || 0);
         _loc2_ = Math.max(_loc2_,scoreCurr);
         txtBestScore.text = String(_loc2_);
         updateBtn();
      }
      
      public function startGame(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:MovieClip = null;
         this.isPlay = true;
         EveryDayActivity.getIns().eliminateAct.count = param1.localStatus.count;
         updateBtn();
         btnStart.buttonIsEnabled(false);
         var _loc4_:Array = param1.ballPool;
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc8_];
            _loc7_ = items[_loc8_];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc2_ = int(_loc3_[_loc6_]);
               _loc5_ = _loc7_[_loc6_];
               this.showIcon(_loc5_,_loc2_);
               _loc6_++;
            }
            _loc8_++;
         }
         this.initMove(param1);
         this.initText();
      }
      
      private function resetTime() : void
      {
         TimeFactory.getIns().removeTime(this.name);
         var _loc2_:int = int(gameData.costTime || 0);
         var _loc1_:int = helpVo.time - _loc2_;
         if(this.isPlay)
         {
            if(_loc1_ > 0)
            {
               TimeFactory.getIns().createDownTime(this.name,_loc1_,onTime,true);
            }
            else
            {
               txtTime.text = "0";
               sendOver();
            }
         }
      }
      
      public function initMove(param1:Object) : void
      {
         gameData = param1;
         this.isPlay = !gameData.eliminateAct;
         this.resetTime();
         selects.length = 0;
         log = param1.log;
         if(param1.score)
         {
            scoreCurr = param1.score;
         }
         if(param1.step)
         {
            currStep = param1.step;
            updateText();
         }
         setTimeout(this.startMove,speedTime * 1000);
      }
      
      public function showIcon(param1:Object, param2:int) : void
      {
         param1.filters = null;
         var _loc3_:IconLoad = param1.icon;
         var _loc4_:ThreeHitEnergyVo = Unify.vo(param2,"ThreeHitEnergy");
         _loc3_.load(_loc3_.getIconUrlByType("threeHit",_loc4_.icon));
         param1.x = param1.ox;
         param1.y = param1.oy;
         param1.scaleX = param1.scaleY = 0;
         TweenMax.to(param1,speedTime,{
            "scaleX":1,
            "scaleY":1,
            "ease":Elastic.easeOut
         });
      }
      
      public function startMove() : void
      {
         var targets:Array;
         var addNews:Array;
         var i:int;
         var target:Object;
         var new1:Object;
         var new2:Object;
         var tarItem:MovieClip;
         var item1:MovieClip;
         var item2:MovieClip;
         var p1:Point;
         var p2:Point;
         var params:Array;
         var iconMc:MovieClip;
         if(ThreeHitBridge.isClosed(this))
         {
            return;
         }
         if(log && log.length > 0)
         {
            targets = log[0].merge;
            addNews = log[0]["new"];
            trace(log.length,Unify.toString(log));
            log.splice(0,1);
            i = 0;
            while(i < targets.length)
            {
               target = targets[i];
               new1 = addNews[2 * i];
               new2 = addNews[2 * i + 1];
               tarItem = getIconMc(target);
               item1 = getIconMc(new1);
               item2 = getIconMc(new2);
               p1 = new Point(tarItem.x,tarItem.y);
               p2 = new Point(tarItem.x,tarItem.y);
               params = [[tarItem,item1,item2],[target,new1,new2]];
               TweenMax.to(item1,speedTime,{
                  "x":p1.x,
                  "y":p1.y
               });
               TweenMax.to(item2,speedTime,{
                  "x":p2.x,
                  "y":p2.y
               });
               TweenMax.to(tarItem,speedTime,{
                  "onComplete":onTweenCom,
                  "onCompleteParams":params
               });
               i = i + 1;
            }
            setTimeout(startMove,speedTime * 1500);
         }
         else
         {
            this.removeCover();
            if(gameData.eliminateAct)
            {
               if(isPlayGameOver)
               {
                  return;
               }
               isPlayGameOver = true;
               this.addCover(5);
               i = 0;
               while(i < iconMcs.length)
               {
                  iconMc = iconMcs[i];
                  TweenMax.to(iconMc,1,{"alpha":0});
                  i = i + 1;
               }
               effect.gotoAndPlay(2);
               setTimeout(function():void
               {
                  gameOver();
               },1400);
               ThreeHitBridge.laterGive(this,this.gameData);
            }
         }
      }
      
      public function getIconMc(param1:Object) : MovieClip
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < iconMcs.length)
         {
            _loc2_ = iconMcs[_loc3_];
            if(_loc2_.pos.x == param1.x && _loc2_.pos.y == param1.y)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function onTweenCom(... rest) : void
      {
         if(ThreeHitBridge.isClosed(this))
         {
            return;
         }
         var _loc7_:MovieClip = rest[0][0];
         var _loc4_:MovieClip = rest[0][1];
         var _loc3_:MovieClip = rest[0][2];
         var _loc6_:Object = rest[1][0];
         var _loc5_:Object = rest[1][1];
         var _loc2_:Object = rest[1][2];
         this.showIcon(_loc7_,_loc6_.v);
         this.showIcon(_loc4_,_loc5_.v);
         this.showIcon(_loc3_,_loc2_.v);
         _loc7_.light.visible = true;
         _loc7_.light.play();
      }
      
      protected function onTime(param1:Object) : void
      {
         txtTime.text = param1.value;
         if(param1.value == 0 && this.isPlay)
         {
            sendOver();
         }
      }
      
      protected function sendOver() : void
      {
         this.newDispatchEvent("over");
      }
      
      public function gameOver() : void
      {
         if(!propMessage)
         {
            return;
         }
         this.clearData();
         updateText();
         currStep = 0;
         scoreCurr = 0;
         TimeFactory.getIns().removeTime(this.name);
         this.removeCover();
         this.addCover(playAniTime);
         this.playAnimation();
         this.updateReward();
         this.isPlayGameOver = false;
      }
      
      public function playAnimation() : void
      {
         this.updateBossHp(true);
      }
      
      private function updateBossHp(param1:* = false) : void
      {
         var _loc6_:String = null;
         var _loc4_:String = null;
         var _loc5_:Object = EveryDayActivity.getIns().eliminateAct;
         var _loc2_:int = bossRemainHp;
         var _loc3_:Array = helpVo.stateHp.split(";");
         var _loc7_:int = Unify.findRangeIndex(helpVo.stateHp,_loc2_) + 1;
         if(!param1)
         {
            boss.gotoAndPlay("s" + _loc7_ + "1");
            this.bossIndex = _loc7_;
         }
         else
         {
            _loc6_ = bossIndex == _loc7_ ? "2" : "3";
            _loc4_ = "s" + bossIndex + _loc6_;
            role.gotoAndPlay("s2");
            boss.gotoAndPlay(_loc4_);
            this.bossIndex = _loc7_;
            this.playBossHp();
         }
         progress.value = 1 - _loc2_ / helpVo.bossHpMax;
         if(_loc2_ <= 0)
         {
            boss.gotoAndStop(boss.totalFrames);
            if(param1)
            {
               role.gotoAndPlay("s3");
            }
         }
      }
      
      protected function playBossHp() : void
      {
         var _loc2_:int = int(gameData.score);
         var _loc1_:Boolean = _loc2_ >= helpVo.nearScore;
         numHp.baoji.visible = _loc1_;
         numCom.setTextures(this.getClass(_loc1_ ? "baojiNumber" : "bleedNumber"));
         numCom.number = _loc2_;
         numHp.y = 160;
         numHp.alpha = 0;
         TweenMax.to(numHp,2,{
            "alpha":1,
            "y":130
         });
         TweenMax.to(numHp,1,{
            "alpha":0,
            "delay":2
         });
      }
      
      protected function get bossRemainHp() : int
      {
         return int(helpVo.bossHpMax - EveryDayActivity.getIns().eliminateAct.totalHit);
      }
      
      private function addBtnEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         progress.progressmc.addEventListener("mouseOver",onMouseOver);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.createMcButton("btnReward_" + _loc2_);
            this.removeMcBtnEvent(_loc1_);
            _loc1_.isButtonModel = true;
            _loc1_.buttonmc.addEventListener("mouseOver",onMouseOver);
            _loc1_.buttonmc.addEventListener("click",onGetReward);
            mcBtns.push(_loc1_.buttonmc);
            _loc2_++;
         }
         this.updateReward();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:DisplayObject = param1.currentTarget as DisplayObject;
         if(_loc4_ == progress.progressmc)
         {
            _loc5_ = int(EveryDayActivity.getIns().eliminateAct.totalHit);
            _loc2_ = bossRemainHp;
            _loc2_ = _loc2_ < 0 ? 0 : _loc2_;
            TipsManager.getIns().showSimple(Unify.tip(1213,[_loc5_,_loc2_]),_loc4_);
         }
         else
         {
            _loc3_ = Unify.tip(1214).split(";");
            _loc6_ = int(_loc4_.name.split("_")[1]);
            TipsManager.getIns().showSimple(_loc3_[_loc6_],_loc4_);
         }
      }
      
      public function updateReward() : void
      {
         var _loc6_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Boolean = false;
         var _loc3_:Array = EveryDayActivity.getIns().eliminateAct.reward || [];
         var _loc5_:int = int(EveryDayActivity.getIns().eliminateAct.totalHit);
         var _loc4_:Array = helpVo.killHp.split(";");
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc2_ = mcBtns[_loc6_];
            _loc2_.redPoint.visible = false;
            _loc2_.getIcon.visible = false;
            if(_loc5_ >= _loc4_[_loc6_])
            {
               _loc1_ = _loc3_[_loc6_] != 1;
               _loc2_.redPoint.visible = _loc1_;
               _loc2_.getIcon.visible = !_loc1_;
            }
            _loc6_++;
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.getIcon.visible == false && _loc2_.redPoint.visible)
         {
            _loc3_ = int(_loc2_.name.split("_")[1]);
            this.newDispatchEvent("update",{"index":_loc3_});
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.isPlay = false;
         ThreeHitBridge.close(this);
      }
   }
}

