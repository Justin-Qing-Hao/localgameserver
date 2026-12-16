package modules.jumpOneJump.view
{
   import modules.utils.ModuleRole;
   
   public class JOJRole extends ModuleRole
   {
      
      private var currState:String;
      
      public function JOJRole(param1:String)
      {
         this.moduleName = param1;
         super(true);
      }
      
      override protected function createRole() : void
      {
         this.mainPanel = this.addMovieClip("role");
         this.initCom();
      }
      
      protected function setCurrState(param1:String) : void
      {
         currState = param1;
         this.mainPanel.gotoAndPlay(currState);
      }
      
      override public function jumpUp() : void
      {
         this.setCurrState("jumpUp");
      }
      
      override public function jumpDown() : void
      {
         this.setCurrState("jumpDown");
      }
      
      override public function get isJumpDown() : Boolean
      {
         return currState == "jumpDown";
      }
      
      override public function idle() : void
      {
         this.setCurrState("idle");
      }
      
      public function readly() : void
      {
         this.setCurrState("readly");
      }
   }
}

