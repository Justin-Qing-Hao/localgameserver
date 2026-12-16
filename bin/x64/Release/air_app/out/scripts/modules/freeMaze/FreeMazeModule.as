package modules.freeMaze
{
   import modules.BasicModule;
   
   public class FreeMazeModule extends BasicModule
   {
      
      public function FreeMazeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

