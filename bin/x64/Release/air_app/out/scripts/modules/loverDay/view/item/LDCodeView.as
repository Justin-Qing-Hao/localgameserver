package modules.loverDay.view.item
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class LDCodeView extends BasicView
   {
      
      private var txtInput:TextField;
      
      public function LDCodeView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("codePanel");
         super.render();
         this.addEvent("btn_cancel");
         this.addEvent("btn_change");
         txtInput = TextManager.createInputTextField(336,262,223,25,"none",18);
         this.addChild(txtInput);
      }
      
      public function setCode(param1:String = "") : void
      {
      }
      
      private function addEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      private function removeEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_cancel":
               break;
            case "btn_change":
               if(this.txtInput.text == "")
               {
                  this.alert(0,"请输入爱心码");
                  return;
               }
               this.newDispatchEvent("change",{"cdkey":this.txtInput.text});
         }
         this.removeFromParent();
      }
   }
}

