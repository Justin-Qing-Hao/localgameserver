package modules.wishPool
{
   import modules.BasicModule;
   
   public class WishPoolModule extends BasicModule
   {
      
      public function WishPoolModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

