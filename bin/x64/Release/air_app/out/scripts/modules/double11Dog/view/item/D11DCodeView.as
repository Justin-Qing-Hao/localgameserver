package modules.double11Dog.view.item
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class D11DCodeView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      private var txtInput:TextField;
      
      public function D11DCodeView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("codePanel");
         super.render();
         this.addEvent("btn_cancel");
         this.addEvent("btn_copy");
         this.addEvent("btn_change");
         txtTitle = this.createTextField(335,235,270,27,"center",20);
         txtInput = TextManager.createInputTextField(358,277,223,25,"none",18);
         this.addChild(txtInput);
         getBtn("btn_change").y = getBtn("btn_copy").y;
      }
      
      public function setCode(param1:String = "") : void
      {
         var _loc2_:Boolean = param1 == "";
         getBtn("btn_change").visible = _loc2_;
         getBtn("btn_copy").visible = !_loc2_;
         var _loc3_:Array = ItemVoManager.getIns().getTipsContentById(522).split(";");
         txtTitle.text = _loc2_ ? _loc3_[0] : _loc3_[1];
         txtInput.text = param1;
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
            case "btn_copy":
               Unify.copyString(this.txtInput.text);
               break;
            case "btn_change":
               this.newDispatchEvent("change",{"cdkey":this.txtInput.text});
         }
         this.removeFromParent();
      }
   }
}

