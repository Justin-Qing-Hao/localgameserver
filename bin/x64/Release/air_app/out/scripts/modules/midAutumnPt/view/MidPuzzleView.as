package modules.midAutumnPt.view
{
   import com.greensock.TweenMax;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.DateModelManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.midAutumnPt.model.MidAutPtProxy;
   import modules.utils.MathUtils;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   
   public class MidPuzzleView extends BasicView
   {
      
      protected var container:MovieClip;
      
      protected var containerMin:MovieClip;
      
      private var cards:Array = [];
      
      private var startPos:Point;
      
      private var currCard:Sprite;
      
      private var endCard:Sprite;
      
      private var emptyCard:Sprite;
      
      private var rightPoss:Array = [];
      
      private var endPoint:Point;
      
      private var txtTime:TextField;
      
      private var txtStep:TextField;
      
      private var txtDownTime:TextField;
      
      private var step:int = 0;
      
      private var btnTicket:SimpleButton;
      
      private var boxView:BoxView;
      
      private var image:Bitmap;
      
      private var timeStart:Number = 0;
      
      private var mcProgress:MovieClip;
      
      private var btnFree:SimpleButton;
      
      public function MidPuzzleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("puzzlePanel");
         super.render();
         container = this.getMc("container");
         container.removeChildren();
         containerMin = this.getMc("containerMin");
         containerMin.removeChildren();
         btnTicket = this.getBtn("btnTicket");
         btnFree = this.getBtn("btnFree");
         mcProgress = this.getMc("mcProgress");
         txtTime = this.createTextField(688,145,90,34,"center",26,16632607,true,10704659);
         txtStep = this.createTextField(704,261,58,36,"center",28,16632607,true,10704659);
         txtDownTime = this.createTextField(323,523,58,32,"center",24,16632607,true,10704659);
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(856);
         boxView = new BoxView(this.moduleName);
         boxView.newAddEventListener("event-click",onOpenBox);
      }
      
      public function initData() : void
      {
         if(container)
         {
            this.step = 0;
            this.txtStep.text = "0";
            this.txtTime.text = "00:00";
            this.removeTime();
            this.buttonIsGray(btnTicket,false);
            this.loadIcon();
            this.showBtn();
            this.initFreeBtnTime();
         }
      }
      
      private function showBtn() : void
      {
         mcProgress.visible = true;
         btnTicket.visible = true;
         this.buttonIsGray(btnFree,true);
         mcProgress.gotoAndStop(1);
      }
      
      private function onOpenBox(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      private function loadIcon() : void
      {
         var _loc2_:String = null;
         container.removeChildren();
         containerMin.removeChildren();
         this.cards.length = 0;
         this.rightPoss.length = 0;
         var _loc1_:Array = MidAutPtProxy.help.icon.split(";");
         _loc2_ = _loc1_[Math.floor(Math.random() * _loc1_.length)];
         _loc2_ = AssetsURL.getIconUrl("midAutumnPt/" + _loc2_);
         AssetManager.getIns().loadAsset(_loc2_,"pic",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap.smoothing = true;
         this.image = _loc2_.bitmap;
         this.startDownTime();
      }
      
      private function startDownTime() : void
      {
         this.addCover(-1);
         this.container.addChild(this.image);
         var _loc1_:ITime = TimeFactory.getIns().createTime("MidPuzzle");
         _loc1_.showNum = 1;
         _loc1_.setBackFunction(onDownTime);
         _loc1_.setTimeStart(MidAutPtProxy.help.countdown);
      }
      
      private function onDownTime(param1:Object) : void
      {
         if(param1.value > 0)
         {
            txtDownTime.text = Unify.tip(864,param1.value);
         }
         else
         {
            txtDownTime.text = "";
            this.removeCover();
            this.container.removeChildren();
            this.loadBitmap();
            this.addTime();
         }
      }
      
      private function loadBitmap() : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:Matrix = null;
         var _loc9_:BitmapData = null;
         var _loc2_:Bitmap = null;
         var _loc10_:Sprite = null;
         var _loc8_:Bitmap = this.image;
         var _loc3_:int = 3;
         var _loc11_:int = 3;
         var _loc4_:Number = _loc8_.width / _loc3_;
         var _loc1_:Number = _loc8_.height / _loc11_;
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc11_)
            {
               _loc13_ = _loc7_ * _loc4_;
               _loc12_ = _loc6_ * _loc1_;
               _loc5_ = new Matrix();
               _loc5_.translate(-_loc13_,-_loc12_);
               _loc9_ = new BitmapData(_loc4_,_loc1_);
               _loc9_.draw(_loc8_,_loc5_,null,null,new Rectangle(0,0,_loc4_,_loc1_));
               _loc2_ = new Bitmap(_loc9_);
               _loc10_ = new Sprite();
               _loc10_.x = _loc13_;
               _loc10_.y = _loc12_;
               _loc10_.addChild(_loc2_);
               _loc10_.addChild(BasicUI.getRectOut(_loc4_,_loc1_,8734259,0,0));
               container.addChild(_loc10_);
               this.cards.push(_loc10_);
               this.rightPoss.push(new Point(_loc13_,_loc12_));
               _loc10_.addEventListener("mouseDown",this.onMouseDown);
               _loc10_.name = String(this.cards.length);
               _loc6_++;
            }
            _loc7_++;
         }
         endCard = this.cards.pop();
         endCard.removeEventListener("mouseDown",this.onMouseDown);
         emptyCard = BasicUI.getRect(_loc4_,_loc1_,0,0,0,0);
         emptyCard.x = endCard.x;
         emptyCard.y = endCard.y;
         endPoint = new Point(endCard.x,endCard.y);
         endCard.x = endCard.y = 0;
         containerMin.addChild(endCard);
         container.addChild(emptyCard);
         this.randomCard();
      }
      
      private function randomCard() : void
      {
         var _loc9_:int = 0;
         var _loc8_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:Sprite = null;
         var _loc4_:int = 0;
         var _loc3_:int = emptyCard.width + 20;
         var _loc1_:Number = cards.length * 5 + 1;
         _loc9_ = 0;
         while(_loc9_ < _loc1_)
         {
            _loc8_ = [];
            _loc7_ = 0;
            while(_loc7_ < cards.length)
            {
               _loc5_ = cards[_loc7_];
               _loc4_ = MathUtils.twoDistance(_loc5_,emptyCard);
               if(_loc4_ < _loc3_)
               {
                  _loc8_.push(_loc5_);
               }
               _loc7_++;
            }
            _loc5_ = _loc8_[Math.floor(Math.random() * _loc8_.length)];
            MathUtils.twoChangeSeat(_loc5_,emptyCard);
            _loc9_++;
         }
         var _loc6_:int = int(cards.length);
         var _loc2_:int = this.rightCount;
         if(_loc2_ == _loc6_)
         {
            this.randomCard();
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc4_:Sprite = param1.currentTarget as Sprite;
         var _loc2_:int = emptyCard.width + 20;
         var _loc3_:int = MathUtils.twoDistance(_loc4_,emptyCard);
         if(_loc3_ < _loc2_)
         {
            MathUtils.twoChangeSeat(_loc4_,emptyCard);
            this.step++;
            this.txtStep.text = "" + this.step;
         }
         this.checkIsRight();
      }
      
      private function complete() : void
      {
         this.succeed();
         this.newDispatchEvent("complete");
      }
      
      private function succeed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Sprite = null;
         this.removeTime();
         var _loc2_:int = int(this.cards.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = this.cards[_loc3_];
            _loc1_.removeEventListener("mouseDown",this.onMouseDown);
            _loc3_++;
         }
         container.addChild(endCard);
         endCard.x = container.x + 350;
         endCard.y = container.y + 140;
         TweenMax.to(endCard,1,{
            "x":emptyCard.x,
            "y":emptyCard.y
         });
         setTimeout(showBox,1000);
      }
      
      private function showBox() : void
      {
         this.addChild(boxView);
         boxView.alpha = 0;
         TweenMax.to(boxView,1,{"alpha":1});
      }
      
      public function ticketComplete() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Point = null;
         var _loc2_:Sprite = null;
         var _loc4_:int = 1;
         this.addCover(_loc4_);
         this.buttonIsGray(btnTicket,true);
         this.buttonIsGray(btnFree,true);
         var _loc3_:int = int(this.cards.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc1_ = rightPoss[_loc5_];
            _loc2_ = this.cards[_loc5_];
            TweenMax.to(_loc2_,_loc4_,{
               "x":_loc1_.x,
               "y":_loc1_.y
            });
            _loc5_++;
         }
         emptyCard.x = endPoint.x;
         emptyCard.y = endPoint.y;
         setTimeout(succeed,_loc4_ * 1000);
      }
      
      private function get rightCount() : int
      {
         var _loc5_:int = 0;
         var _loc2_:Point = null;
         var _loc3_:Sprite = null;
         var _loc4_:int = rightPoss.length - 1;
         var _loc1_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = rightPoss[_loc5_];
            _loc3_ = container.getChildByName(String(_loc5_ + 1)) as Sprite;
            if(_loc2_.x == _loc3_.x && _loc2_.y == _loc3_.y)
            {
               _loc1_++;
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      private function checkIsRight() : void
      {
         var _loc2_:int = int(cards.length);
         var _loc1_:int = this.rightCount;
         if(_loc1_ == _loc2_)
         {
            this.complete();
         }
      }
      
      private function addTime() : void
      {
         var _loc1_:ITime = TimeFactory.getIns().createTime(this.moduleName,"up");
         _loc1_.showNum = 2;
         _loc1_.setBackFunction(this.onTime);
         _loc1_.setTimeStart(0);
      }
      
      private function onTime(param1:Object) : void
      {
         this.txtTime.text = param1.show;
         this.freeBtnProgress();
      }
      
      private function removeTime() : void
      {
         TimeFactory.getIns().removeTime(this.moduleName);
      }
      
      private function initFreeBtnTime() : void
      {
         this.timeStart = DateModelManager.getIns().getLocalDate().time;
      }
      
      private function freeBtnProgress() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         if(mcProgress.visible)
         {
            _loc2_ = DateModelManager.getIns().getLocalDate().time;
            _loc1_ = (_loc2_ - this.timeStart) / 1000;
            _loc3_ = Math.floor(_loc1_ / MidAutPtProxy.help.puzzleFreeTime * 100);
            mcProgress.gotoAndStop(_loc3_);
            if(_loc3_ >= 100)
            {
               mcProgress.visible = false;
               btnTicket.visible = false;
               this.buttonIsGray(btnFree,false);
            }
         }
      }
      
      public function get freeNum() : int
      {
         return MidAutPtProxy.help.puzzleFreeComplete - EveryDaySetting.getIns().puzzleFreeComplete;
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.removeTime();
         if(this.boxView)
         {
            this.boxView.removeFromParent();
         }
         super.removeFromParent(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import modules.basic.BasicView;

class BoxView extends BasicView
{
   
   private var box:MovieClip;
   
   public function BoxView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("openBox");
      box = this.getMc("box");
      box.mouseChildren = true;
      box.addEventListener("click",onClick);
      box.addFrameScript(box.totalFrames - 1,sendMessage);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      box.play();
   }
   
   private function sendMessage() : void
   {
      box.stop();
      this.newDispatchEvent("event-click");
   }
   
   override public function removeFromParent(param1:Boolean = false) : void
   {
      box.gotoAndStop(1);
      super.removeFromParent(param1);
   }
}
