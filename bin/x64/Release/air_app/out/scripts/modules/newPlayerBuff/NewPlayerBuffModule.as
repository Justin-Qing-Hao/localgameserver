package modules.newPlayerBuff
{
   import modules.BasicModule;
   
   public class NewPlayerBuffModule extends BasicModule
   {
      
      public function NewPlayerBuffModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("mainPanel");
         super.render();
         this.createTitleText(439,528,409,"",979,"right",18,16777215);
      }
   }
}

