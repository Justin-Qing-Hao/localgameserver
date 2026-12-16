package modules.catchFishMonster.view
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.utils.RoleDisplay;
   import modules.utils.time.TimeFactory;
   
   public class CFMGameView extends BasicView
   {
      
      private var roleDisplay:RoleDisplay;
      
      private var isPlay:Boolean;
      
      private var roleSpeedDown:Number = 1.5;
      
      private var roleSpeedUp:Number = 30;
      
      private var stoneSpeed:Number = 3;
      
      private var clearTime:Number;
      
      private var stoneType:Number = 0;
      
      private var isShowHit:Number = 0;
      
      private var stoneTime:Number = 3000;
      
      private var container:MovieClip;
      
      private var fishMonster:MovieClip;
      
      private var txtTime:TextField;
      
      public function CFMGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gamePanel");
         super.render();
         container = this.getMc("container");
         fishMonster = this.getMc("fishMonster");
         this.addEventListener("enterFrame",onLoop);
         this.stage.addEventListener("keyUp",onKeyUp);
         createRole();
         txtTime = this.createTextField(420,10,100,20,"center",18,16777215,true);
         fishMonster.addFrameScript(fishMonster.totalFrames - 1,playBarrier);
      }
      
      private function createRole() : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.isOrigEquip = true;
         roleDisplay.createRole(userVo);
         roleDisplay.createHitArea();
         roleDisplay.hitSprite.alpha = isShowHit;
         this.addChild(roleDisplay);
      }
      
      public function start() : void
      {
         isPlay = true;
         removeStone();
         roleDisplay.x = -100;
         roleDisplay.y = 370;
         roleDisplay.jumpDown();
         fishMonster.x = 200;
         fishMonster.gotoAndPlay(1);
         TweenMax.to(roleDisplay,1,{"x":230});
         TweenMax.to(fishMonster,1,{"x":800});
         stoneTime = 3000;
         stoneSpeed = 3;
         createStone(700);
         TimeFactory.getIns().createUpTime(this.moduleName,onTime);
      }
      
      private function onTime(param1:Object) : void
      {
         txtTime.text = param1.show;
      }
      
      private function removeStone() : void
      {
         var _loc1_:Array = [];
         while(container.numChildren > 0)
         {
            container.removeChild(container.getChildAt(0));
         }
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         var y:Number;
         var e:KeyboardEvent = param1;
         if(e.keyCode == 32 && isPlay)
         {
            y = roleDisplay.y - roleSpeedUp;
            roleDisplay.jumpUp();
            TweenMax.to(roleDisplay,0.2,{
               "y":y,
               "onComplete":function():void
               {
                  roleDisplay.jumpDown();
               }
            });
         }
      }
      
      private function createStone(param1:int = 940) : void
      {
         var up1:MovieClip;
         var up2:MovieClip;
         var x:int = param1;
         clearTimeout(clearTime);
         stoneType = stoneType + 1;
         up1 = this.getMovieClip("up1");
         up2 = this.getMovieClip("up2");
         up1.name = "up1";
         up2.name = "up2";
         setHitShow(up1);
         setHitShow(up2);
         up1.x = up2.x = x;
         up1.scaleY = up2.scaleY = 1;
         container.addChild(up1);
         container.addChild(up2);
         if(stoneType % 2 == 0)
         {
            up1.y = -230 + offY;
            up2.y = 730 + offY;
            up2.scaleY = -1;
         }
         else
         {
            up2.y = -150 + offY;
            up1.y = 800 + offY;
            up1.scaleY = -1;
         }
         if(isPlay)
         {
            clearTime = setTimeout(function():void
            {
               createStone();
            },stoneTime);
            if(stoneTime > 1000)
            {
               stoneTime -= 30;
               stoneSpeed += 0.05;
            }
            if(Math.random() < 0.5)
            {
               fishMonster.gotoAndPlay("s1");
            }
         }
      }
      
      private function setHitShow(param1:MovieClip) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:int = param1.numChildren;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.getChildAt(_loc4_) as MovieClip;
            _loc2_ && (_loc2_.alpha = isShowHit);
            _loc4_++;
         }
      }
      
      private function playBarrier() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc1_:int = 0;
         var _loc2_:int = container.numChildren;
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = container.getChildAt(_loc4_) as MovieClip;
            _loc1_ = Math.random() * 10 + 5;
            if(_loc3_.y < 0)
            {
               if(_loc3_.name == "up2")
               {
                  if(_loc3_.y > -100)
                  {
                     _loc1_ = 0;
                  }
                  if(_loc3_.y < -170)
                  {
                     _loc1_ *= 2;
                  }
               }
               else if(_loc3_.name == "up1")
               {
                  if(_loc3_.y > -180)
                  {
                     _loc1_ = 0;
                  }
                  if(_loc3_.y < -320)
                  {
                     _loc1_ *= 2;
                  }
               }
               _loc1_ = _loc3_.y + _loc1_;
            }
            else
            {
               if(_loc3_.name == "up1")
               {
                  if(_loc3_.y < 750)
                  {
                     _loc1_ = 0;
                  }
                  if(_loc3_.y > 870)
                  {
                     _loc1_ *= 2;
                  }
               }
               else if(_loc3_.name == "up2")
               {
                  if(_loc3_.y < 670)
                  {
                     _loc1_ = 0;
                  }
                  if(_loc3_.y > 750)
                  {
                     _loc1_ *= 2;
                  }
               }
               _loc1_ = _loc3_.y - _loc1_;
            }
            if(_loc1_ != 0 && Math.random() > 0)
            {
               TweenMax.to(_loc3_,0.5,{"y":_loc1_});
            }
            _loc4_++;
         }
      }
      
      private function get offY() : Number
      {
         var _loc1_:Number = Math.random() * 60;
         return Math.random() > 0.5 ? _loc1_ : -_loc1_;
      }
      
      private function onLoop(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:MovieClip = null;
         if(isPlay)
         {
            roleDisplay.y += roleSpeedDown;
            _loc3_ = container.numChildren;
            _loc5_ = [];
            _loc8_ = 0;
            while(_loc8_ < _loc3_)
            {
               _loc6_ = container.getChildAt(_loc8_) as MovieClip;
               if(_loc6_)
               {
                  _loc6_.x -= stoneSpeed;
                  if(_loc6_.x < -400)
                  {
                     _loc5_.push(_loc6_);
                  }
                  _loc4_ = _loc6_.numChildren;
                  _loc7_ = 0;
                  while(_loc7_ < _loc4_)
                  {
                     _loc2_ = _loc6_.getChildAt(_loc7_) as MovieClip;
                     if(_loc2_)
                     {
                        if(roleDisplay.hitSprite.hitTestObject(_loc2_))
                        {
                           gameOver();
                           return;
                        }
                     }
                     _loc7_++;
                  }
               }
               _loc8_++;
            }
            _loc3_ = int(_loc5_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc3_)
            {
               container.removeChild(_loc5_[_loc8_]);
               _loc8_++;
            }
            if(roleDisplay.y < 50)
            {
               gameOver();
               return;
            }
            if(roleDisplay.y > 650)
            {
               gameOver();
               return;
            }
         }
      }
      
      private function gameOver() : void
      {
         isPlay = false;
         roleDisplay.idel();
         fishMonster.gotoAndStop(1);
         TimeFactory.getIns().removeTime(this.moduleName);
         this.againSure(0,"游戏结束").backFunction = function():void
         {
            removeFromParent();
         };
      }
      
      override public function dispose() : void
      {
         if(this.stage)
         {
            this.removeEventListener("enterFrame",onLoop);
            this.stage.removeEventListener("keyUp",onKeyUp);
         }
         super.dispose();
      }
   }
}

