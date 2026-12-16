package modules.catchFishMonster
{
   import modules.BasicModule;
   
   public class CatchFishMonsterModule extends BasicModule
   {
      
      public function CatchFishMonsterModule()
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

