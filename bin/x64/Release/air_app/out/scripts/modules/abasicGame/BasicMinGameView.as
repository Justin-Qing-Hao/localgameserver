package modules.abasicGame
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.utils.ModuleRole;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class BasicMinGameView extends BasicView
   {
      
      protected var role:ModuleRole;
      
      protected var isComplete:Boolean;
      
      protected var txtScore:TextField;
      
      protected var txtItemNum:TextField;
      
      protected var meter:int = 0;
      
      protected var score:int = 0;
      
      protected var isPlay:Boolean = true;
      
      protected var progress:McProgressBar;
      
      public function BasicMinGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gamePanel");
         super.render();
         this.createRole();
         this.createText();
         this.createProgress();
      }
      
      protected function createProgress() : void
      {
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
      }
      
      protected function createText() : void
      {
         txtScore = this.createTextField(810,7,109,25,"left",18,16776960,true);
         txtItemNum = this.createTextField(811,41,88,25,"left",18,16776960,true);
         this.initScore();
      }
      
      protected function createRole() : void
      {
         role = new ModuleRole();
         role.createHitPoint(0);
         role.createHitRole(0);
         role.newAddEventListener("complete",onComplete);
         this.addChild(role);
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         this.isComplete = true;
         this.open();
      }
      
      public function open() : void
      {
         if(isComplete)
         {
            this.close();
            this.addEventListener("enterFrame",onLoop);
            this.addEventListener("click",onClick);
         }
      }
      
      public function close() : void
      {
         this.removeEventListener("enterFrame",onLoop);
         this.removeEventListener("click",onClick);
      }
      
      protected function initScore() : void
      {
         this.meter = 0;
         this.score = 0;
         this.txtScore.text = "分数：0";
         this.updateItemNum();
      }
      
      protected function updateScore() : void
      {
         this.setProgress(score / 100);
         this.txtScore.text = "分数：" + score;
         this.updateItemNum();
      }
      
      protected function updateItemNum() : void
      {
         this.txtItemNum.text = "道具：" + Unify.perItem("",this.score);
      }
      
      protected function onLoop(param1:Event) : void
      {
         if(isPlay == false)
         {
            return;
         }
      }
      
      protected function onOver(param1:MoonEvent) : void
      {
         this.isPlay = false;
         this.role.die();
         setTimeout(gameOver,100);
      }
      
      protected function gameOver() : void
      {
         this.isPlay = false;
         this.newDispatchEvent("over",this.score);
      }
      
      public function restart() : void
      {
         if(this.isComplete)
         {
            this.isPlay = true;
            this.setProgress(0);
            this.initScore();
         }
      }
      
      protected function setProgress(param1:Number) : void
      {
         if(progress)
         {
            progress.value = param1;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
      }
      
      override public function dispose() : void
      {
         if(role)
         {
            role.removeFromParent(true);
            role = null;
         }
         this.close();
         super.dispose();
      }
   }
}

