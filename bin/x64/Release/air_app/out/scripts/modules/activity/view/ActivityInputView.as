package modules.activity.view
{
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class ActivityInputView extends BasicView
   {
      
      private var text:TextField;
      
      private var maxChars:int = 15;
      
      public var vo:ActivityVo;
      
      public function ActivityInputView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("inputPanel");
         super.render();
         text = TextManager.createInputTextField(152,11,227,25,"none",18,6233605);
         text.maxChars = maxChars;
         text.restrict = "a-zA-Z0-9";
         this.addChild(text);
      }
      
      public function setIsInput(param1:int) : void
      {
         this.getBtn("btn_submit").visible = param1 == 1;
      }
      
      public function get data() : String
      {
         return text != null ? text.text : "-1";
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

