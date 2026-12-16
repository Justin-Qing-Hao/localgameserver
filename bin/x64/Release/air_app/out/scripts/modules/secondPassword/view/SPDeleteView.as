package modules.secondPassword.view
{
   public class SPDeleteView extends SPBasicView
   {
      
      public function SPDeleteView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("deletePanel");
         super.render();
         txtInput = this.getTxtInput(440,276);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

