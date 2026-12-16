package modules.union.view.utils
{
   import org.moon.TextManager;
   
   public class UnionApplyCaptchaView extends UnionRenameView
   {
      
      private var param:Object;
      
      public function UnionApplyCaptchaView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("applyCaptcha");
      }
      
      override protected function createBtn() : void
      {
         btnSure = mainPanel["btnSure"];
         btnSure.addEventListener("click",onClick);
      }
      
      override protected function createTxt() : void
      {
         txtInput = TextManager.createInputTextField(360,276,222,25,"none",18,16777215);
         txtInput.restrict = "0-9";
         txtInput.maxChars = 6;
         this.addChild(txtInput);
      }
      
      public function setParam(param1:Object) : void
      {
         param = param1;
      }
      
      override protected function sendMessage() : void
      {
         if(int(txtInput.text) == param.password)
         {
            this.newDispatchEvent("change",param);
         }
         else
         {
            alert(0,"验证码不对");
         }
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         param = null;
         super.dispose();
      }
   }
}

