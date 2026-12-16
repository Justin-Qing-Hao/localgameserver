package modules.gameHelp
{
   import modules.BasicModule;
   
   public class GameHelpModule extends BasicModule
   {
      
      public function GameHelpModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

