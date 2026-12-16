package modules.oldPlayerReturn
{
   import modules.BasicModule;
   
   public class OldPlayerReturnModule extends BasicModule
   {
      
      public function OldPlayerReturnModule()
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

