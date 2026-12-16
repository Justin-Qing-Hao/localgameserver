package modules.gameHighJump.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.abasicGame.BasicMinGameView;
   import modules.gameHighJump.model.GHJProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HJGameView extends BasicMinGameView
   {
      
      private var cloud:HJCloud;
      
      private var roleMoveY:int = 0;
      
      private var jumpTrget:int = 0;
      
      public function HJGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
         this.createCloud();
         this.cloud.setRole(role);
      }
      
      private function createCloud() : void
      {
         cloud = new HJCloud(this.moduleName);
         cloud.newAddEventListener("remove",onCloud);
         cloud.newAddEventListener("over",onOver);
         this.mainPanel.content.addChild(cloud);
      }
      
      protected function onCloud(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(this.role.y < cloud.middle)
         {
            _loc5_ = GHJProxy.helpVo.jumpHigh;
            _loc3_ = GHJProxy.helpVo.perScore.split(",");
            _loc4_ = int(_loc3_[0]);
            _loc2_ = int(_loc3_[1]);
            this.meter += _loc5_;
            score += Math.floor(_loc5_ / _loc4_ * _loc2_);
            this.updateScore();
         }
      }
      
      override protected function onLoop(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         if(isPlay == false)
         {
            return;
         }
         var _loc5_:Number = this.stage.mouseX;
         if(_loc5_ < 150)
         {
            _loc5_ = 150;
         }
         if(_loc5_ > 800)
         {
            _loc5_ = 800;
         }
         var _loc3_:Number = _loc5_ - this.role.x;
         if(Math.abs(_loc3_) > 10)
         {
            this.role.x += _loc3_ * 0.11;
            this.role.scaleX = _loc3_ > 0 ? 1 : -1;
            this.role.run();
         }
         else
         {
            this.role.idle();
         }
         if(this.roleMoveY != 0)
         {
            _loc2_ = 0.2;
            _loc4_ = (this.jumpTrget - this.role.y) * _loc2_ * roleMoveY;
            this.role.y += _loc4_;
            if(this.role.y < cloud.middle)
            {
               this.cloud.y -= _loc4_;
            }
            if(this.roleMoveY == -1)
            {
               this.cloud.checkFall();
            }
            roleMoveY == 1 ? this.role.jumpUp() : this.role.jumpDown();
            if(Math.abs(this.jumpTrget - this.role.y) < 10)
            {
               roleMoveY = -1;
            }
            if(this.role.getStatus() != "dead")
            {
               if(this.roleMoveY == -1)
               {
                  if(cloud.checkHit())
                  {
                     if(cloud.curr.itemVo.id == 1)
                     {
                        cloud.setRolePosY(cloud.curr);
                        this.roleMoveY = 0;
                     }
                     else
                     {
                        this.jumpTrget = this.role.y - cloud.jumpHigh;
                        this.roleMoveY = 1;
                        this.score += cloud.curr.itemVo.score;
                        this.updateScore();
                     }
                  }
               }
               else
               {
                  cloud.dieHit();
               }
            }
         }
         cloud.onLoop();
         if(this.role.y - this.role.height > 590)
         {
            this.gameOver();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(this.role.y > 500)
         {
            this.jumpTrget = this.role.y - GHJProxy.helpVo.jumpHigh;
            this.roleMoveY = 1;
            this.isPlay = true;
         }
      }
      
      override public function restart() : void
      {
         super.restart();
         if(this.isComplete)
         {
            this.roleMoveY = 0;
            this.cloud.restart();
         }
      }
      
      override protected function updateScore() : void
      {
         super.updateScore();
         cloud.meter = meter;
      }
      
      override protected function updateItemNum() : void
      {
         this.txtItemNum.text = "道具：" + Unify.perItem(GHJProxy.helpVo.perItem,this.score);
      }
      
      override public function dispose() : void
      {
         this.close();
         super.dispose();
      }
   }
}

