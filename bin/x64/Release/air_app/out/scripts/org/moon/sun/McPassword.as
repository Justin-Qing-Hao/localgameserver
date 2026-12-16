package org.moon.sun
{
   import com.ywxgame.utils.StringFilter;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   
   public class McPassword extends BasicContent
   {
      
      private var mainPanel:MovieClip;
      
      private var txtTitle:TextField;
      
      private var txtInput:TextField;
      
      private var btnSure:SimpleButton;
      
      public var backFunction:Function;
      
      public function McPassword(param1:String)
      {
         super();
         mainPanel = MaterialManager.getIns().getMovieClip("passwordPanel");
         this.addChild(mainPanel);
         txtTitle = TextManager.createTextField(274,231,392,25,"center",18);
         txtTitle.text = param1;
         this.addChild(txtTitle);
         txtInput = TextManager.createInputTextField(360,276,222,25,"none",18,16777215);
         txtInput.restrict = "0-9";
         txtInput.maxChars = 6;
         this.addChild(txtInput);
         btnSure = mainPanel["btnSure"];
         btnSure.addEventListener("click",onClick);
      }
      
      public function setTxtInput(param1:String, param2:int = 10) : void
      {
         txtInput.restrict = null;
         txtInput.text = param1;
         txtInput.maxChars = param2;
      }
      
      public function addBtnCancel() : void
      {
         var close:* = function(param1:MoonEvent):void
         {
            button.removeEvent();
            button.removeEventListener("click",close);
            removeFromParent(true);
         };
         var button:McButton = new McButton();
         button.buttonmc = MaterialManager.getIns().getMovieClip("warn_button_cancel");
         this.addChild(button.buttonmc);
         button.buttonmc.x = btnSure.x;
         button.buttonmc.y = btnSure.y;
         btnSure.x -= 100;
         button.buttonmc.x += 100;
         button.addEvent();
         button.isButtonModel = true;
         button.newAddEventListener("event-down",close);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = txtInput.text;
         _loc2_ = Unify.deleteSpacing(_loc2_);
         if(_loc2_ == "")
         {
            CreateComponent.createAutoWarnBar("不能空着不写");
            return;
         }
         if(StringFilter.containsFilter(_loc2_))
         {
            CreateComponent.createAutoWarnBar("名字中不能带敏感词汇",3,150);
            return;
         }
         this.backFunction(_loc2_);
         this.removeFromParent(true);
      }
      
      override public function dispose() : void
      {
         if(btnSure)
         {
            btnSure.removeEventListener("click",onClick);
            btnSure = null;
         }
      }
   }
}

