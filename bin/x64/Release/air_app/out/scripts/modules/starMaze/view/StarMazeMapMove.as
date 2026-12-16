package modules.starMaze.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import modules.basic.BasicView;
   
   public class StarMazeMapMove extends BasicView
   {
      
      protected static const LEFT:String = "LEFT";
      
      protected static const RIGHT:String = "RIGHT";
      
      protected var btnLeft:SimpleButton;
      
      protected var btnRight:SimpleButton;
      
      protected var bg:MovieClip;
      
      protected var container:MovieClip;
      
      protected var _moveDistance:int = 20;
      
      protected var waitTimer:int;
      
      protected var timer:Timer;
      
      protected var moveStatc:String;
      
      protected var dragStartX:int = 0;
      
      public function StarMazeMapMove(param1:MovieClip)
      {
         this.mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         btnLeft = this.getBtn("btn_left");
         btnRight = this.getBtn("btn_right");
         btnLeft.addEventListener("mouseDown",onMouseDown);
         btnRight.addEventListener("mouseDown",onMouseDown);
         container = this.mainPanel["container"];
         bg = this.mainPanel["bg"];
         mainPanel.parent.addEventListener("mouseDown",onDragStart);
      }
      
      protected function onDragStart(param1:MouseEvent) : void
      {
         dragStartX = param1.stageX - container.x;
         mainPanel.stage.addEventListener("mouseMove",onDragMove);
         mainPanel.stage.addEventListener("mouseUp",onDragEnd);
      }
      
      protected function onDragMove(param1:MouseEvent) : void
      {
         var _loc4_:Number = param1.stageX - dragStartX;
         var _loc2_:int = GameData.STAGE_WIDTH - container.width;
         var _loc3_:int = 0;
         if(_loc4_ > _loc3_)
         {
            _loc4_ = _loc3_;
         }
         else if(_loc4_ < _loc2_)
         {
            _loc4_ = _loc2_;
         }
         container.x = _loc4_;
         this.updateBg();
      }
      
      protected function onDragEnd(param1:MouseEvent) : void
      {
         if(mainPanel && mainPanel.stage)
         {
            mainPanel.stage.removeEventListener("mouseMove",onDragMove);
            mainPanel.stage.removeEventListener("mouseUp",onDragEnd);
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_left")
         {
            waitTimer = setTimeout(addTimer,500,"LEFT");
            moveLeft();
         }
         else
         {
            waitTimer = setTimeout(addTimer,500,"RIGHT");
            moveRight();
         }
         mainPanel.stage.addEventListener("mouseUp",onMouseUp);
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         clearTimeout(waitTimer);
         removeTimer();
         mainPanel.stage.removeEventListener("mouseUp",onMouseUp);
      }
      
      protected function moveRight() : void
      {
         var _loc1_:Number = GameData.STAGE_WIDTH - container.width;
         if(container.x > _loc1_)
         {
            container.x -= _moveDistance;
            if(container.x <= _loc1_)
            {
               container.x = _loc1_;
               removeTimer();
            }
         }
         this.updateBg();
      }
      
      protected function moveLeft() : void
      {
         if(container.x < 0)
         {
            container.x += _moveDistance;
            if(container.x >= 0)
            {
               container.x = 0;
               removeTimer();
            }
         }
         this.updateBg();
      }
      
      protected function updateBg() : void
      {
         var _loc1_:int = GameData.STAGE_WIDTH;
         bg.x = container.x / (container.width - _loc1_) * (bg.width - _loc1_);
      }
      
      private function addTimer(param1:String) : void
      {
         moveStatc = param1;
         removeTimer();
         timer = new Timer(50);
         timer.addEventListener("timer",onEnterFrame);
         timer.start();
      }
      
      private function removeTimer() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onEnterFrame);
            timer = null;
         }
      }
      
      protected function onEnterFrame(param1:TimerEvent) : void
      {
         if(moveStatc == "LEFT")
         {
            moveLeft();
         }
         else
         {
            moveRight();
         }
      }
      
      public function synchPos(param1:Object) : void
      {
         container.x = param1.x;
         this.updateBg();
      }
      
      override public function dispose() : void
      {
         if(mainPanel && mainPanel.stage)
         {
            mainPanel.stage.removeEventListener("mouseUp",onMouseUp);
            mainPanel.stage.removeEventListener("mouseDown",onDragStart);
         }
         super.dispose();
      }
   }
}

