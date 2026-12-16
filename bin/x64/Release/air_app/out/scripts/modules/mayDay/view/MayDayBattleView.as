package modules.mayDay.view
{
   import com.greensock.TweenMax;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.WorkersDayVo;
   import modules.basic.BasicView;
   import modules.mayDay.model.MayDayProxy;
   import modules.utils.time.TimeFrame;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class MayDayBattleView extends BasicView
   {
      
      private var url:String;
      
      private var animal:AnimalManage;
      
      private const DC:String = "downCount";
      
      private var downCount:MovieClip;
      
      private var time:TimeFrame;
      
      private var txtTime:TextField;
      
      private var vo:WorkersDayVo;
      
      private var endPanel:MovieClip;
      
      private var txtEndScore:TextField;
      
      private var txtScore:TextField;
      
      private var score:Number;
      
      private var timeStart:Number;
      
      public function MayDayBattleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("battlePanel");
         super.render();
         downCount = mainPanel["downCount"];
         downCount.addFrameScript(downCount.totalFrames - 1,startKill);
         downCount.gotoAndStop(1);
         txtTime = createTextField(428,0,83,40,"center",30,16777215,true);
         txtScore = createTextField(47,540,88,25,"left",18,16777215);
         time = new TimeFrame();
         time.newAddEventListener("time",timeHandler);
         vo = MayDayProxy.workerDayVo;
         this.createEnd();
         this.start();
      }
      
      private function createEnd() : void
      {
         endPanel = getMovieClip("showPanel");
         txtEndScore = TextManager.createTextField(265,283,409,28,"center",20,16777164);
         endPanel.addChild(txtEndScore);
         endPanel.btn.addEventListener("click",onGameOver);
      }
      
      private function onGameOver(param1:MouseEvent) : void
      {
         this.newDispatchEvent("complete",score);
      }
      
      public function start() : void
      {
         downCount.visible = true;
         downCount.gotoAndPlay(1);
      }
      
      private function timeHandler(param1:MoonEvent) : void
      {
         var _loc3_:Number = DateModelManager.getIns().getLocalDate().time;
         var _loc2_:int = (_loc3_ - timeStart) / 1000;
         var _loc5_:Number = vo.totalTime - _loc2_;
         var _loc4_:String = DateModelManager.getIns().numberFormat(_loc5_);
         txtTime.text = "00:" + _loc4_;
         if(_loc5_ <= 0)
         {
            txtTime.text = "00:00";
            this.gameOver();
         }
         if(animal)
         {
            animal.timeHandler();
         }
      }
      
      private function startKill() : void
      {
         timeStart = DateModelManager.getIns().getLocalDate().time;
         txtTime.text = "00:" + vo.totalTime;
         time.start(1000);
         downCount.stop();
         downCount.visible = false;
         this.addCartoon();
      }
      
      private function addCartoon() : void
      {
         url = AssetsURL.getCartoonUrl("mayDay.swf");
         AssetManager.getIns().loadAsset(url,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         animal = new AnimalManage(_loc2_);
         animal.txtScore = txtScore;
         this.addChild(animal);
      }
      
      private function gameOver() : void
      {
         time.stop();
         this.addChild(endPanel);
         endPanel.alpha = 0;
         TweenMax.to(endPanel,1,{"alpha":1});
         score = animal.gameScore;
         txtEndScore.text = "粮食：" + score;
         animal.removeFromParent(true);
         animal = null;
      }
      
      override public function dispose() : void
      {
         if(time)
         {
            endPanel.btn.removeEventListener("click",onGameOver);
            time.dispose();
            time = null;
         }
         super.dispose();
      }
   }
}

import com.greensock.TweenMax;
import com.wdcgame.net.AssetItem;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.ui.Mouse;
import models.vo.module.ItemVoManager;
import models.vo.module.WorkersPointVo;
import modules.basic.BasicView;
import modules.utils.time.TimeFrame;
import org.moon.event.MoonEvent;

class AnimalManage extends BasicView
{
   
   private var assetItem:AssetItem;
   
   private var time:TimeFrame;
   
   private var timeName:String = "AnimalManage";
   
   private var count:int = 0;
   
   private var vos:Array;
   
   private var animals:Array;
   
   private var racket:MovieClip;
   
   private var score:int = 0;
   
   public var txtScore:TextField;
   
   public function AnimalManage(param1:AssetItem)
   {
      super();
      this.assetItem = param1;
   }
   
   override protected function render() : void
   {
      vos = ItemVoManager.getIns().getConfigVosByKey("WorkersPoint");
      time = new TimeFrame();
      time.newAddEventListener("time",loop);
      this.start();
      racket = getMovieClip("racket");
      this.addChild(racket);
      racket.startDrag(racket);
      racket.addFrameScript(0,(function():*
      {
         var onHandler:Function;
         return onHandler = function():void
         {
            racket.stop();
         };
      })());
      racket.addEventListener("click",onKill);
      racket.area.alpha = 0;
      Mouse.hide();
      this.updateScore();
   }
   
   private function start() : void
   {
      var _loc2_:int = 0;
      var _loc1_:WorkersPointVo = null;
      animals = [];
      score = 0;
      _loc2_ = 0;
      while(_loc2_ < vos.length)
      {
         _loc1_ = vos[_loc2_];
         this.addAnimal(_loc1_);
         _loc2_++;
      }
      time.start();
   }
   
   public function timeHandler() : void
   {
      var _loc4_:int = 0;
      var _loc1_:Animal = null;
      var _loc3_:WorkersPointVo = null;
      count = Number(count) + 1;
      var _loc2_:int = int(animals.length);
      _loc4_ = 0;
      while(_loc4_ < _loc2_)
      {
         _loc1_ = animals[_loc4_];
         if(count % _loc1_.vo.durationTime == 0)
         {
            _loc1_.isActivity = false;
         }
         _loc4_++;
      }
      _loc4_ = 0;
      while(_loc4_ < vos.length)
      {
         _loc3_ = vos[_loc4_];
         if(count % _loc3_.appearTime == 0)
         {
            this.addAnimal(_loc3_);
         }
         _loc4_++;
      }
   }
   
   private function onKill(param1:MouseEvent) : void
   {
      var _loc4_:Boolean = false;
      var _loc8_:int = 0;
      var _loc3_:Animal = null;
      var _loc7_:MovieClip = null;
      var _loc2_:int = 0;
      var _loc5_:MovieClip = null;
      racket.play();
      var _loc6_:int = int(animals.length);
      _loc8_ = 0;
      while(_loc8_ < _loc6_)
      {
         _loc3_ = animals[_loc8_];
         if(_loc3_.isMove && _loc3_.hitTestObject(racket.area))
         {
            if(_loc3_.vo.hit == 1)
            {
               _loc4_ = true;
            }
            else if(Math.random() < _loc3_.vo.hit)
            {
               _loc4_ = true;
            }
            else
            {
               _loc7_ = getMovieClip("miss");
               _loc7_.x = _loc3_.x;
               _loc7_.y = _loc3_.y;
               TweenMax.to(_loc7_,1,{
                  "y":_loc3_.y - 20,
                  "onComplete":onComplete,
                  "onCompleteParams":[_loc7_]
               });
               this.addChild(_loc7_);
            }
            break;
         }
         _loc8_++;
      }
      if(_loc4_)
      {
         _loc2_ = _loc3_.vo.point;
         this.score += _loc2_;
         this.updateScore();
         _loc5_ = getMovieClip("number");
         _loc5_.gotoAndStop(Math.abs(_loc2_));
         _loc5_.x = _loc3_.x;
         _loc5_.y = _loc3_.y;
         _loc5_.sign.gotoAndStop(_loc2_ > 0 ? 2 : 1);
         TweenMax.to(_loc5_,1,{
            "y":_loc3_.y - 20,
            "onComplete":onComplete,
            "onCompleteParams":[_loc5_]
         });
         this.addChild(_loc5_);
         _loc3_.die();
         TweenMax.to(_loc3_,1,{
            "alpha":0,
            "onComplete":onAniDie,
            "onCompleteParams":[_loc3_]
         });
      }
   }
   
   private function updateScore() : void
   {
      this.txtScore.text = "粮食：" + gameScore;
   }
   
   public function get gameScore() : int
   {
      score = score > 0 ? score : 0;
      return score;
   }
   
   private function onAniDie(param1:Animal) : void
   {
      param1.isDie = true;
   }
   
   private function onComplete(param1:MovieClip) : void
   {
      this.removeChild(param1);
   }
   
   private function addAnimal(param1:WorkersPointVo) : void
   {
      var _loc2_:Animal = new Animal(assetItem,param1);
      var _loc3_:int = 100;
      if(Math.random() < 0.5)
      {
         _loc2_.x = -_loc3_;
         _loc2_.changeOrien(1);
      }
      else
      {
         _loc2_.x = 940 + _loc3_;
         _loc2_.changeOrien(-1);
      }
      if(param1.isFly)
      {
         _loc2_.y = 40 + Math.random() * 416;
      }
      else
      {
         _loc2_.y = 480 + Math.random() * 30;
      }
      animals.push(_loc2_);
      this.addChildAt(_loc2_,0);
   }
   
   private function removeAnimal(param1:Animal) : void
   {
      param1.removeFromParent(true);
      param1 = null;
   }
   
   private function loop(param1:MoonEvent) : void
   {
      var _loc5_:int = 0;
      var _loc3_:Animal = null;
      var _loc4_:int = 0;
      var _loc2_:Number = Number(param1.data);
      _loc5_ = 0;
      while(_loc5_ < animals.length)
      {
         _loc3_ = animals[_loc5_];
         if(_loc3_.isMove)
         {
            _loc3_.x += _loc3_.vx * _loc3_.vs * _loc2_;
            if(_loc3_.isActivity)
            {
               if(_loc3_.x > 940)
               {
                  _loc3_.changeOrien(-1);
               }
               else if(_loc3_.x < 0)
               {
                  _loc3_.changeOrien(1);
               }
            }
            else
            {
               _loc4_ = 100;
               if(_loc3_.x > 940 + _loc4_)
               {
                  this.animals.splice(_loc5_--,1);
                  this.removeAnimal(_loc3_);
               }
               else if(_loc3_.x < 0 - _loc4_)
               {
                  this.animals.splice(_loc5_--,1);
                  this.removeAnimal(_loc3_);
               }
            }
         }
         if(_loc3_.isDie)
         {
            this.animals.splice(_loc5_--,1);
            this.removeAnimal(_loc3_);
         }
         _loc5_++;
      }
   }
   
   override public function getClass(param1:String) : Class
   {
      return assetItem.getClass(param1) as Class;
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      var _loc1_:Animal = null;
      if(animals)
      {
         Mouse.show();
         time.dispose();
         time = null;
         racket.removeEventListener("click",onKill);
         _loc2_ = int(animals.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = animals[_loc3_];
            this.removeAnimal(_loc1_);
            _loc3_++;
         }
         animals = null;
         assetItem = null;
      }
   }
}

class Animal extends BasicView
{
   
   private var assetItem:AssetItem;
   
   private var mc:MovieClip;
   
   public var vo:WorkersPointVo;
   
   public var vx:Number;
   
   public var vs:Number = 1;
   
   public var isActivity:Boolean = true;
   
   public var isMove:Boolean = true;
   
   public var isDie:Boolean = false;
   
   public function Animal(param1:AssetItem, param2:WorkersPointVo)
   {
      super();
      this.assetItem = param1;
      this.vo = param2;
   }
   
   override protected function render() : void
   {
      mc = getMovieClip(vo.resourceId);
      this.addChild(mc);
   }
   
   override public function getClass(param1:String) : Class
   {
      return assetItem.getClass(param1) as Class;
   }
   
   public function changeOrien(param1:int) : void
   {
      this.vs = param1;
      this.scaleX = param1;
      this.changeSpeed();
   }
   
   protected function changeSpeed() : void
   {
      this.vx = vo.speed[0] + Math.random() * vo.speed[1];
   }
   
   public function die() : void
   {
      this.isMove = false;
      mc.gotoAndStop("die");
   }
   
   override public function dispose() : void
   {
      assetItem = null;
   }
}
