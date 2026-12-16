package modules.union.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class UnionCreateView extends BasicView
   {
      
      private var txtInput:TextField;
      
      public function UnionCreateView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("unionCreate");
         super.render();
         txtInput = TextManager.createInputTextField(358,241,222,25,"none",18,16777215);
         txtInput.maxChars = 6;
         this.addChild(txtInput);
      }
      
      public function get data() : Object
      {
         return txtInput.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

