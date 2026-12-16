package modules.union.view.utils
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class UnionRenameView extends BasicView
   {
      
      protected var btnSure:SimpleButton;
      
      protected var btnClose:SimpleButton;
      
      protected var txtInput:TextField;
      
      public function UnionRenameView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("renamePanel");
      }
      
      override protected function render() : void
      {
         createBtn();
         createTxt();
      }
      
      protected function createBtn() : void
      {
         btnSure = mainPanel["btnSure"];
         btnClose = mainPanel["btnClose"];
         btnSure.addEventListener("click",onClick);
         btnClose.addEventListener("click",onClick);
      }
      
      protected function createTxt() : void
      {
         txtInput = TextManager.createInputTextField(360,268,222,25,"none",18,16777215);
         txtInput.maxChars = 6;
         this.addChild(txtInput);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnSure)
         {
            sendMessage();
         }
         else
         {
            this.removeFromParent();
         }
      }
      
      protected function sendMessage() : void
      {
         if(txtInput.text != "")
         {
            this.newDispatchEvent("change",txtInput.text);
         }
         else
         {
            alert(0,"名字不能为空");
         }
      }
      
      override public function dispose() : void
      {
         if(btnSure)
         {
            btnSure.removeEventListener("click",onClick);
            btnSure = null;
         }
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
            btnClose = null;
         }
         if(txtInput)
         {
            txtInput = null;
         }
         super.dispose();
      }
   }
}

