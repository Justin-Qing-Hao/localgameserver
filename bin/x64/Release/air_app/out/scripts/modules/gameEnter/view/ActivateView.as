package modules.gameEnter.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class ActivateView extends BasicView
   {
      
      private var txtInput:TextField;
      
      private var maxChars:int = 15;
      
      public function ActivateView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("activatePanel");
         super.render();
         txtInput = TextManager.createInputTextField(366,319,217,25,"none",18,16777215);
         txtInput.maxChars = maxChars;
         txtInput.restrict = "a-zA-Z0-9";
         mainPanel.addChild(txtInput);
      }
      
      public function get cdkey() : String
      {
         return txtInput.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

