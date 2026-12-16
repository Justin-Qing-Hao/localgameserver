package modules.secondPassword.view
{
   import flash.text.TextField;
   
   public class SPChangeView extends SPBasicView
   {
      
      protected var oldInput:TextField;
      
      public function SPChangeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("changePanel");
         super.render();
         oldInput = this.getTxtInput(438,213);
         txtInput = this.getTxtInput(438,295);
         new2Input = this.getTxtInput(438,336);
      }
      
      public function get oldPassword() : String
      {
         return oldInput.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

