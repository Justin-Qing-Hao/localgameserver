package viewers.component
{
   import com.wdcgame.engine.core.GameFrame;
   import flash.events.Event;
   import org.moon.AutoWarnBar;
   
   public class RequestQcTip extends AutoWarnBar
   {
      
      private var _fname:String;
      
      public function RequestQcTip(param1:String)
      {
         this.fname = param1;
         super();
         this.focusRect = false;
         GameFrame.stage.focus = this;
         start(10);
         this.addScreenWall();
         this.addEventListener("enterFrame",FOCUS_IN);
      }
      
      protected function FOCUS_IN(param1:Event) : void
      {
         GameFrame.stage.focus = this;
      }
      
      public function get fname() : String
      {
         return _fname;
      }
      
      public function set fname(param1:String) : void
      {
         _fname = param1;
      }
      
      override protected function updateTime() : void
      {
         label = "等待【" + fname + "】接受切磋邀请中...(" + timeNum + "秒)";
         super.updateTime();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         this.removeEventListener("enterFrame",FOCUS_IN);
      }
   }
}

