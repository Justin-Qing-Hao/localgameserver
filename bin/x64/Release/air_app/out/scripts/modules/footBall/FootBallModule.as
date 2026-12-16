package modules.footBall
{
   import modules.BasicModule;
   
   public class FootBallModule extends BasicModule
   {
      
      public function FootBallModule()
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

