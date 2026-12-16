package modules.secondPassword
{
   import modules.BasicModule;
   
   public class SecondPasswordModule extends BasicModule
   {
      
      public function SecondPasswordModule()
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

