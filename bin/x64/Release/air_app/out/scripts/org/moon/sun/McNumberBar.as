package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.utils.MaterialManager;
   import org.moon.NumberBar;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class McNumberBar extends NumberBar
   {
      
      public var nodes:Array = [];
      
      public function McNumberBar()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function initSkin() : void
      {
      }
      
      public function addMcItem(param1:McButton, param2:String) : void
      {
         var _loc3_:int = int(buttons.length);
         param1.name = "index-" + _loc3_;
         param1.addEvent();
         param1.newAddEventListener("event-up",onMouseHandler);
         buttons.push(param1);
         if(param2 == "add")
         {
            buttonDown = param1;
            buttonDic["down"] = buttonDown;
         }
         else
         {
            buttonUp = param1;
            buttonDic["up"] = buttonUp;
         }
      }
      
      public function setLongDown() : void
      {
         buttonDown.isLongDown = true;
         buttonUp.isLongDown = true;
         buttonDown.newAddEventListener("event-long-down",onMouseHandler);
         buttonUp.newAddEventListener("event-long-down",onMouseHandler);
      }
      
      public function addTextItem(param1:TextField) : void
      {
         textField = param1;
         textField.restrict = "0-9";
         textField.addEventListener("change",onTextChange);
      }
      
      public function setTextEmpay() : void
      {
         addTextItem(new TextField());
      }
      
      public function removeButtonmc() : void
      {
         if(buttonUp.buttonmc)
         {
            buttonUp.buttonmc.parent.removeChild(buttonUp.buttonmc);
            buttonUp.buttonmc = null;
         }
         if(buttonDown.buttonmc)
         {
            buttonDown.buttonmc.parent.removeChild(buttonDown.buttonmc);
            buttonDown.buttonmc = null;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         super.visible = param1;
         buttonUp.buttonmc.visible = param1;
         buttonDown.buttonmc.visible = param1;
         _loc2_ = 0;
         while(_loc2_ < nodes.length)
         {
            nodes[_loc2_].visible = param1;
            _loc2_++;
         }
      }
      
      public function createMaterialSkin() : void
      {
         var createMcButton:* = function(param1:String, param2:MovieClip):McButton
         {
            var _loc4_:MovieClip = param2.getChildByName(param1) as MovieClip;
            addChild(_loc4_);
            var _loc3_:McButton = new McButton();
            _loc3_.buttonmc = _loc4_;
            return _loc3_;
         };
         var numMc:MovieClip = MaterialManager.getIns().getMovieClip("addRemoveNum");
         var txt:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         numMc.addChild(txt);
         this.addChild(numMc);
         txt.text = "1";
         addMcItem(createMcButton("btn_remove",numMc),"remove");
         addMcItem(createMcButton("btn_add",numMc),"add");
         addTextItem(txt);
      }
      
      protected function onMoonHandler(param1:MoonEvent) : void
      {
      }
   }
}

