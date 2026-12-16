package modules.secondPassword.view
{
   public class SPInputView extends SPBasicView
   {
      
      public function SPInputView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("inputPanel");
         super.render();
         txtInput = this.getTxtInput(441,276);
         txtInput.displayAsPassword = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

