package modules.backpack
{
   import modules.BasicModule;
   
   public class BackpackModule extends BasicModule
   {
      
      public function BackpackModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
      }
   }
}

