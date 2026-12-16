package modules.jumpOneJump.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quint;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import localjump.LocalJumpUI;
   import models.GameData;
   import models.vo.module.JumpVo;
   import modules.basic.BasicView;
   import modules.jumpOneJump.model.JOJProxy;
   import modules.utils.ModuleRole;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class JOJGameView extends BasicView
   {
      
      private var role:ModuleRole;
      
      private var isPlay:Boolean;
      
      private var isBackMove:Boolean;
      
      private var isAddPower:Boolean;
      
      private var power:MovieClip;
      
      private var meter:Number = 0;
      
      private var pixel:Number = 0;
      
      private var speedX:Number;
      
      private var speedY:Number;
      
      private var sign:Number;
      
      private var container:MovieClip;
      
      private var loopBg:JOJLoopBg;
      
      private var isInitComplete:Boolean;
      
      private var txtMeter:TextField;
      
      private var txtHelp:TextField;
      
      private var txtProp:TextField;
      
      private var jumpVo:JumpVo;
      
      private var blood:MovieClip;
      
      private var distance:MovieClip;
      
      private var isEnd:Boolean;
      
      private var txtTalk:TextField;
      
      public function JOJGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gamePanel");
         super.render();
         container = mainPanel["container"];
         blood = mainPanel["blood"];
         distance = mainPanel["distance"];
         this.power = mainPanel["power"];
         loopBg = new JOJLoopBg(this.moduleName);
         loopBg.newAddEventListener("change",onChange);
         loopBg.newAddEventListener("remove",onChange);
         loopBg.newAddEventListener("add",onChange);
         loopBg.newAddEventListener("ROLE_PASS",onChange);
         container.addChild(loopBg);
         this.createRole();
         this.loopBg.setRole(this.role);
         this.txtMeter = createTextField(433,46,92,20,"center",14,16777215);
         this.txtProp = createTextField(466,79,40,27,"center",20,16777215);
         this.txtHelp = createTitleText(287,555,364,"",462,"center",18,0);
         this.txtTalk = createTextField(0,0,10,10,"center",30,16777215,true);
         this.initData();
         this.updateText();
         if(this.getBtn("btn_close"))
         {
            this.getBtn("btn_close").visible = false;
         }
      }
      
      public function restart() : void
      {
         if(this.isInitComplete)
         {
            TweenMax.killAll();
            this.txtTalk.alpha = 0;
            this.role.idle();
            this.initData();
            this.loopBg.restart();
         }
      }
      
      private function initData() : void
      {
         this.isPlay = false;
         this.isBackMove = false;
         this.isAddPower = false;
         this.isEnd = true;
         if(LocalJumpUI.init(this,initData))
         {
            return;
         }
         this.addDownEvent(true);
         this.blood.gotoAndStop(1);
         this.power.gotoAndStop(1);
         this.distance.gotoAndStop(1);
         this.power.visible = false;
         this.meter = 0;
         this.pixel = 0;
         this.updateText();
         this.isEnd = false;
      }
      
      private function updateText() : void
      {
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = JOJProxy.helpVo.meterMax;
         meter = meter > _loc1_ ? _loc1_ : meter;
         this.txtMeter.text = meter + "/" + _loc1_;
         this.distance.gotoAndStop(int(meter / _loc1_ * 100));
         JOJProxy.meter = meter;
         var _loc4_:Array = Unify.getItemIdByString(JOJProxy.helpVo.perItem);
         var _loc5_:int = int(_loc4_.length);
         this.txtProp.text = "x0";
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = int(_loc4_[_loc6_]);
            if(meter < _loc3_)
            {
               _loc2_ = int(_loc4_[_loc6_ - 1]);
               this.txtProp.text = "x" + _loc2_;
               break;
            }
            _loc6_ += 2;
         }
      }
      
      private function addDownEvent(param1:Boolean) : void
      {
         this.container.removeEventListener("mouseDown",onClick);
         if(this.stage)
         {
            this.stage.removeEventListener("keyDown",onKey);
         }
         if(param1 == true)
         {
            if(this.stage)
            {
               this.stage.addEventListener("keyDown",onKey);
            }
            this.container.addEventListener("mouseDown",onClick);
         }
      }
      
      private function addUpEvent(param1:Boolean) : void
      {
         this.container.removeEventListener("mouseUp",onClick);
         if(this.stage)
         {
            this.stage.removeEventListener("keyUp",onKey);
         }
         if(param1 == true)
         {
            if(this.stage)
            {
               this.stage.addEventListener("keyUp",onKey);
            }
            this.container.addEventListener("mouseUp",onClick);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.type == "mouseDown")
         {
            this.onClickKey(1);
         }
         else
         {
            this.onClickKey(2);
         }
      }
      
      protected function onKey(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 32)
         {
            if(param1.type == "keyDown")
            {
               this.onClickKey(1);
            }
            else
            {
               this.onClickKey(2);
            }
         }
      }
      
      protected function onClickKey(param1:int) : void
      {
         if(role.isJumpDown)
         {
            this.power.visible = false;
            return;
         }
         if(param1 == 1)
         {
            this.power.gotoAndStop(1);
            this.isAddPower = true;
            this.addPower();
            this.addDownEvent(false);
            this.addUpEvent(true);
            JOJRole(role).readly();
            this.power.x = role.x - 30;
            this.power.y = role.y - role.height - 10;
         }
         else
         {
            this.addUpEvent(false);
            this.isAddPower = false;
            this.isPlay = true;
            this.sign = 1;
            this.speedX = 3 + this.power.currentFrame / 3.5;
            this.speedY = this.role.y - this.power.currentFrame * 6;
            this.role.jumpUp();
            this.loopBg.jumpUp();
         }
         this.power.visible = this.isAddPower;
      }
      
      protected function addPower() : void
      {
         if(this.isAddPower)
         {
            this.power.nextFrame();
            setTimeout(this.addPower,20);
         }
      }
      
      private function createRole() : void
      {
         role = new JOJRole(this.moduleName);
         role.newAddEventListener("complete",onComplete);
         role.createHitPoint();
         role.hitAreaPoint.visible = false;
         this.addChild(role);
         role.x = 0;
         role.y = 535;
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         this.isInitComplete = true;
         this.addEventListener("enterFrame",onLoop);
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         if(this.isEnd)
         {
            return;
         }
         if(isPlay)
         {
            this.pixel += 12;
            this.meter = Math.ceil(this.pixel / JOJProxy.helpVo.perMeter);
            this.updateText();
            _loc2_ = 5;
            this.role.x += this.speedX;
            this.role.y += (this.speedY - this.role.y) / _loc2_ * sign;
            if(Math.abs(this.speedY - this.role.y) < _loc2_)
            {
               sign = -1;
               this.role.jumpDown();
            }
            loopBg.speed = this.speedX;
            loopBg.onLoop();
            if(this.role.y > 590 + this.role.height)
            {
               this.over();
               return;
            }
            if(sign == -1)
            {
               if(loopBg.checkHit())
               {
                  this.pause();
               }
            }
         }
         else if(this.isBackMove)
         {
            this.loopBg.onBackMove();
            if(this.role.x < 200)
            {
               this.loopBg.moveComplete();
               this.isBackMove = false;
            }
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            this.addDownEvent(true);
         }
         else if(param1.type == "remove")
         {
            this.addDownEvent(false);
            this.over();
         }
         else if(param1.type == "add")
         {
            this.pixel += 12;
            this.meter = Math.ceil(this.pixel / JOJProxy.helpVo.perMeter);
            this.updateText();
         }
         else
         {
            this.addDownEvent(false);
            this.end();
         }
      }
      
      protected function pause() : void
      {
         this.role.idle();
         this.isPlay = false;
         setTimeout(this.delay,100);
      }
      
      protected function delay() : void
      {
         this.isBackMove = true;
      }
      
      protected function over() : void
      {
         this.isPlay = false;
         this.isBackMove = false;
         this.isAddPower = false;
         power.gotoAndStop(1);
         this.addDownEvent(false);
         this.addUpEvent(false);
         LocalJumpUI.death(int(meter),blood,resurgence,end);
      }
      
      protected function talk() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(blood.currentFrame == blood.totalFrames)
         {
            txtTalk.y = GameData.STAGE_HEIGHT - 30;
            txtTalk.x = role.x;
            txtTalk.alpha = 0;
            if(JOJProxy.helpVo.meterMax > meter)
            {
               txtTalk.text = "啊... 我还会回来的";
            }
            else
            {
               txtTalk.text = "为何不让我见织女一面？";
            }
            _loc2_ = GameData.STAGE_WIDTH - txtTalk.width >> 1;
            _loc1_ = GameData.STAGE_HEIGHT - 80;
            TweenMax.to(txtTalk,2,{
               "alpha":1,
               "x":_loc2_,
               "y":_loc1_,
               "ease":Quint.easeOut
            });
            TweenMax.to(txtTalk,2,{
               "delay":1,
               "alpha":0
            });
         }
         else
         {
            TweenMax.to(this.role,2,{"x":loopBg.endDistance});
         }
      }
      
      protected function end() : void
      {
         if(isEnd)
         {
            return;
         }
         this.isEnd = true;
         this.talk();
         this.loopBg.end();
         this.addDownEvent(false);
         this.addUpEvent(false);
         this.newDispatchEvent("complete");
      }
      
      protected function resurgence() : void
      {
         this.loopBg.resurgence();
         this.role.idle();
         setTimeout(this.delay,100);
      }
      
      override public function dispose() : void
      {
         LocalJumpUI.abandon();
         if(container)
         {
            this.addDownEvent(false);
            this.addUpEvent(false);
            this.removeEventListener("enterFrame",onLoop);
            this.isAddPower = false;
            this.isPlay = false;
            this.loopBg.removeFromParent(true);
            container = null;
         }
         super.dispose();
      }
   }
}

