package modules.pvpPlayer
{
   import modules.BasicModule;
   
   public class PvpPlayerModule extends BasicModule
   {
      
      public function PvpPlayerModule()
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

