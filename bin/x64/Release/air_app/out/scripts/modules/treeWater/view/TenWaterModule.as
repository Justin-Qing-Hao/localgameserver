package modules.treeWater.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.treeWater.model.TreeWaterProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   
   public class TenWaterModule extends BasicView
   {
      
      private var canvas:Sprite;
      
      private var bullets:Vector.<Bullet> = new Vector.<Bullet>();
      
      private var waters:Vector.<Water> = new Vector.<Water>();
      
      private var edge:Rectangle = new Rectangle(0,0,516,516);
      
      private var wWidth:int;
      
      private var maskSprite:Sprite;
      
      private var level:int = 0;
      
      private const TOTALNUM:int = 10;
      
      private var waterNum:int = 10 - 1;
      
      private var calc:int = 0;
      
      private var hasWater:Boolean;
      
      private var loopNum:int = 0;
      
      private var canCalc:Boolean;
      
      private var startCheck:Boolean;
      
      private var levelText:TextField;
      
      private var waterText:TextField;
      
      private var smMc:MovieClip;
      
      private var txtRemain:TextField;
      
      public var isPlayGame:Boolean;
      
      public var backFunction:Function;
      
      public function TenWaterModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = getMovieClip("main_panel");
         this.addChild(mainPanel);
         super.render();
         waterText = this.createTextField(810,185,72,60,"center",48,16777215);
         levelText = this.createTextField(821,374,51,50,"center",30,16766582,true,8598785);
         mainPanel.addChild(levelText);
         mainPanel.addChild(waterText);
         maskSprite = BasicUI.getRect(940,590,0,0,0,0);
         smMc = getMovieClip("mc_sm");
         var _loc1_:TextField = this.createtTitleTextMultiline(257,163,404,307,"说明",0,20,16580552,true);
         _loc1_.htmlText = TextManager.align(Unify.tip(1080));
         smMc.addChild(_loc1_);
         txtRemain = this.createTextField(375,542,140,25,"center",18,16777215);
         smMc.addChild(txtRemain);
      }
      
      public function start() : void
      {
         this.addChild(smMc);
         smMc.btn_start.addEventListener("click",onStart);
         smMc.btn_test.addEventListener("click",onTest);
         levelText.text = "1";
         waterText.text = "10";
         mainPanel.waterMc.gotoAndStop(30);
         waterNum = 10 - 1;
         level = 0;
         this.show("btn_close");
         txtRemain.text = "今日剩余次数：" + TreeWaterProxy.gameNum;
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(TreeWaterProxy.gameNum > 0)
         {
            this.isPlayGame = true;
            this.onStartGame();
            this.newDispatchEvent("event-click");
         }
         else
         {
            this.alert(0,"今日次数已用完");
         }
      }
      
      private function onTest(param1:MouseEvent) : void
      {
         this.isPlayGame = false;
         this.onStartGame();
      }
      
      private function onStartGame() : void
      {
         smMc.btn_start.removeEventListener("click",onStart);
         smMc.btn_test.removeEventListener("click",onTest);
         this.removeChild(smMc);
         updateLevel();
      }
      
      private function updateLevel() : void
      {
         this.getBtn("btn_close").visible = !this.isPlayGame;
         level = level + 1;
         if(level > 3)
         {
            startFight(true);
            return;
         }
         levelText.text = "" + level;
         initWorld();
         waterNum = waterNum + 1;
         updateWater();
         if(level > 1)
         {
            CreateComponent.createAutoWarnBar("第" + level + "关");
         }
      }
      
      private function updateWater() : void
      {
         var _loc1_:int = int(mainPanel.waterMc.totalFrames);
         mainPanel.waterMc.gotoAndStop(Math.ceil(waterNum / 10 * _loc1_));
         if(waterNum > 0)
         {
            hasWater = true;
         }
         else
         {
            hasWater = false;
            this.addChild(maskSprite);
            waterNum = 0;
         }
         waterText.text = "" + waterNum;
      }
      
      private function initWorld() : void
      {
         var _loc2_:Water = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 6;
         canvas = mainPanel.container;
         var _loc3_:int = 86;
         wWidth = _loc3_ / 2;
         var _loc1_:Array = TreeWaterProxy.helpVo.getData(level - 1);
         _loc6_ = 0;
         while(_loc6_ < 36)
         {
            _loc5_ = int(_loc1_[_loc6_].water);
            if(_loc5_ > 0)
            {
               _loc2_ = new Water(this.moduleName);
               _loc2_.number = _loc5_;
               _loc2_.x = wWidth + Math.floor(_loc6_ / _loc4_) * _loc3_;
               _loc2_.y = wWidth + Math.floor(_loc6_ % _loc4_) * _loc3_;
               _loc2_.newAddEventListener("BOMB",onBomb);
               _loc2_.newAddEventListener("ADD_WATER",onBomb);
               _loc2_.newAddEventListener("HAS_BOMB",onBomb);
               waters.push(_loc2_);
               canvas.addChild(_loc2_);
            }
            _loc6_++;
         }
         this.addEventListener("enterFrame",onLoop);
      }
      
      private function onBomb(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Bullet = null;
         var _loc2_:Water = param1.currentTarget as Water;
         if(param1.type == "ADD_WATER")
         {
            waterNum = waterNum - 1;
            updateWater();
            calc = 0;
            if(_loc2_.number == 5)
            {
               canCalc = true;
            }
            else
            {
               canCalc = false;
            }
            return;
         }
         if(param1.type == "HAS_BOMB")
         {
            startCheck = false;
            return;
         }
         this.addChild(maskSprite);
         var _loc6_:int = int(_loc2_.x);
         var _loc4_:int = int(_loc2_.y);
         waters.splice(waters.indexOf(_loc2_),1);
         _loc2_.removeFromParent(true);
         _loc2_ = null;
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc3_ = new Bullet(this.moduleName);
            canvas.addChild(_loc3_);
            _loc3_.x = _loc6_;
            _loc3_.y = _loc4_;
            _loc3_.setSpeed(_loc5_);
            _loc3_.newAddEventListener("REMOVE",onBullet);
            bullets.push(_loc3_);
            _loc5_++;
         }
         if(waterNum == 0)
         {
            startCheck = true;
         }
         if(canCalc)
         {
            calc = calc + 1;
            if(calc % 3 == 0)
            {
               waterNum = waterNum + 1;
               updateWater();
            }
         }
      }
      
      private function onBullet(param1:MoonEvent) : void
      {
         var _loc2_:Bullet = param1.currentTarget as Bullet;
         _loc2_.removeFromParent(true);
         _loc2_ = null;
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Bullet = null;
         var _loc5_:int = 0;
         var _loc2_:Water = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc7_ = 0;
         while(_loc7_ < bullets.length)
         {
            _loc6_ = bullets[_loc7_];
            _loc6_.update();
            _loc5_ = 0;
            while(_loc5_ < waters.length)
            {
               _loc2_ = waters[_loc5_];
               _loc3_ = _loc2_.x - _loc6_.x;
               _loc4_ = _loc2_.y - _loc6_.y;
               if(Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_) < 10)
               {
                  _loc2_.addNumber();
                  bullets.splice(_loc7_,1);
                  _loc7_--;
                  _loc6_.removeFromParent(true);
                  _loc6_ = null;
                  break;
               }
               _loc5_++;
            }
            if(_loc6_)
            {
               if(_loc6_.x < edge.x || _loc6_.x > edge.width || _loc6_.y < edge.y || _loc6_.y > edge.height)
               {
                  _loc6_.playBomb();
                  bullets.splice(_loc7_,1);
                  _loc7_--;
               }
            }
            if(bullets.length == 0)
            {
               if(this.contains(maskSprite))
               {
                  this.removeChild(maskSprite);
               }
            }
            _loc7_++;
         }
         if(bullets.length == 0)
         {
            if(waters.length == 0)
            {
               this.removeEventListener("enterFrame",onLoop);
               updateLevel();
            }
            if(waterNum == 0)
            {
               loopNum = loopNum + 1;
               if(loopNum == 50)
               {
                  loopNum = 0;
                  if(!hasWater || startCheck)
                  {
                     gameOver();
                  }
               }
            }
         }
      }
      
      private function gameOver() : void
      {
         this.addChild(maskSprite);
         this.removeEventListener("enterFrame",onLoop);
         startFight(false);
      }
      
      private function startFight(param1:Boolean) : void
      {
         var boo:Boolean = param1;
         this.addChild(maskSprite);
         setTimeout(function():void
         {
            backFunction(waterNum);
         },500);
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         var _loc2_:Water = null;
         super.removeFromParent(param1);
         if(maskSprite && this.contains(maskSprite))
         {
            this.removeChild(maskSprite);
         }
         this.removeEventListener("enterFrame",onLoop);
         while(waters.length > 0)
         {
            _loc2_ = waters[0] as Water;
            _loc2_.newRemoveEventListener("BOMB",onBomb);
            _loc2_.newRemoveEventListener("ADD_WATER",onBomb);
            _loc2_.newRemoveEventListener("HAS_BOMB",onBomb);
            waters.splice(0,1);
            _loc2_.removeFromParent(true);
            _loc2_ = null;
         }
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("enterFrame",onLoop);
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.Event;
import flash.events.MouseEvent;
import modules.basic.BasicView;

class Water extends BasicView
{
   
   public static const BOMB:String = "BOMB";
   
   public static const ADD_WATER:String = "ADD_WATER";
   
   public static const HAS_BOMB:String = "HAS_BOMB";
   
   private var _number:int;
   
   private var sprite:MovieClip;
   
   private var isShake:Boolean = false;
   
   private var shakeNum:int = 0;
   
   private var sign:int = -1;
   
   public function Water(param1:String)
   {
      super();
      this.moduleName = param1;
      this.addEventListener("click",onClick);
      this.addEventListener("mouseOver",onMouseOver);
      this.addEventListener("enterFrame",onEnterFrame);
      this.buttonMode = true;
      this.useHandCursor = true;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      addNumber();
      this.newDispatchEvent("ADD_WATER");
   }
   
   private function onMouseOver(param1:MouseEvent) : void
   {
      isShake = true;
      shakeNum = 0;
   }
   
   private function onEnterFrame(param1:Event) : void
   {
      if(isShake)
      {
         sprite.scaleX += sign * 0.03;
         sprite.scaleY += sign * 0.03;
         if(sprite.scaleX < 0.9)
         {
            shakeNum = Number(shakeNum) + 1;
            sign = 1;
         }
         else if(sprite.scaleX > 1)
         {
            shakeNum = Number(shakeNum) + 1;
            sign = -1;
         }
         if(shakeNum == 4)
         {
            sprite.scaleX = 1;
            sprite.scaleY = 1;
            isShake = false;
         }
      }
   }
   
   private function removeWater() : void
   {
      if(sprite && this.contains(sprite))
      {
         this.removeChild(sprite);
         sprite = null;
      }
   }
   
   private function addWater() : void
   {
      sprite = getMovieClip("water");
      switch(int(number) - 1)
      {
         case 0:
            sprite.gotoAndStop(1);
            break;
         case 1:
            sprite.gotoAndStop(10);
            break;
         case 2:
            sprite.gotoAndStop(20);
            break;
         case 3:
            sprite.gotoAndStop(30);
      }
      if(sprite)
      {
         sprite.alpha = 1;
         this.addChildAt(sprite,0);
         sprite.addFrameScript(sprite.totalFrames - 1,stopHandler);
      }
   }
   
   private function stopHandler() : void
   {
      if(sprite)
      {
         sprite.stop();
         this.newDispatchEvent("BOMB");
         removeWater();
      }
   }
   
   public function addNumber() : void
   {
      _number = Number(_number) + 1;
      isShake = true;
      shakeNum = 0;
      sprite.play();
      if(_number == 5)
      {
         this.newDispatchEvent("HAS_BOMB");
      }
   }
   
   public function get number() : int
   {
      return _number;
   }
   
   public function set number(param1:int) : void
   {
      _number = param1;
      removeWater();
      addWater();
   }
   
   override public function dispose() : void
   {
      removeWater();
      this.removeEventListener("click",onClick);
      this.removeEventListener("mouseOver",onMouseOver);
      this.removeEventListener("enterFrame",onEnterFrame);
      super.dispose();
   }
}

class Bullet extends BasicView
{
   
   public static const REMOVE:String = "REMOVE";
   
   private var v:int = 8;
   
   private var mc:MovieClip;
   
   public var vx:int;
   
   public var vy:int;
   
   public function Bullet(param1:String)
   {
      super();
      this.moduleName = param1;
      mc = getMovieClip("min_water");
      this.addChild(mc);
   }
   
   public function setSpeed(param1:int) : void
   {
      if(param1 == 0)
      {
         vx = v;
         this.rotation = 90;
         this.x += 35;
      }
      else if(param1 == 1)
      {
         vx = -1 * v;
         this.x += -35;
         this.rotation = -90;
      }
      else if(param1 == 2)
      {
         vy = v;
         this.rotation = 180;
         this.y += 35;
      }
      else if(param1 == 3)
      {
         vy = -1 * v;
         this.y += -35;
      }
   }
   
   public function update() : void
   {
      this.x += vx;
      this.y += vy;
   }
   
   public function playBomb() : void
   {
      mc.gotoAndPlay(2);
      mc.addFrameScript(mc.totalFrames - 1,stopHandler);
   }
   
   private function stopHandler() : void
   {
      mc.stop();
      this.newDispatchEvent("REMOVE");
   }
}
