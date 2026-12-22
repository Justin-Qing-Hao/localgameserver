package org.moon.sun
{
   import flash.display.DisplayObject;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import org.moon.TextManager;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicLabel;
   
   public class McButton extends BasicButton
   {
      public function setButtonMcXY(xPos:Number,yPos:Number) : void
      {
         if(!buttonmc) return;
         if(!isNaN(xPos)) buttonmc.x = xPos;
         if(!isNaN(yPos)) buttonmc.y = yPos;
      }
      
      private var _hasIcon:Boolean;
      
      private var _isGray:Boolean;
      
      private var txt:TextField;
      
      public var data:Object = {};
      
      public function McButton()
      {
         super();
      }
      
      override protected function initialization() : void
      {
      }
      
      override protected function set currentFrame(param1:int) : void
      {
         if(buttonmc)
         {
            if(param1 <= 3)
            {
               if(buttonmc.totalFrames == 2)
               {
                  if(param1 == 3)
                  {
                     param1 = 2;
                  }
               }
               if(buttonmc.totalFrames == 1)
               {
                  if(param1 >= 2)
                  {
                     param1 = 1;
                  }
               }
               buttonmc.gotoAndStop(param1);
            }
         }
      }
      
      override public function addEvent() : void
      {
         buttonmc.addEventListener("mouseOver",onMouseHanlder);
         buttonmc.addEventListener("mouseOut",onMouseHanlder);
         buttonmc.addEventListener("mouseDown",onMouseHanlder);
         buttonmc.addEventListener("mouseUp",onMouseHanlder);
      }
      
      public function removeMouseOver() : void
      {
         buttonmc.removeEventListener("mouseOver",onMouseHanlder);
      }
      
      public function removeMouseDown() : void
      {
         buttonmc.removeEventListener("mouseDown",onMouseHanlder);
      }
      
      override public function removeEvent() : void
      {
         if(buttonmc)
         {
            buttonmc.removeEventListener("mouseOver",onMouseHanlder);
            buttonmc.removeEventListener("mouseOut",onMouseHanlder);
            buttonmc.removeEventListener("mouseDown",onMouseHanlder);
            buttonmc.removeEventListener("mouseUp",onMouseHanlder);
         }
      }
      
      override public function addIcon(param1:DisplayObject, param2:int = 0, param3:int = 0) : void
      {
         this.icon = param1;
         buttonmc.addChild(param1);
         param1.x = param2;
         param1.y = param3;
         _hasIcon = true;
      }
      
      override public function removeIcon() : void
      {
         if(icon && buttonmc.contains(icon))
         {
            buttonmc.removeChild(icon);
            icon = null;
            _hasIcon = false;
         }
      }
      
      override public function get isButtonModel() : Boolean
      {
         return _isButtonModel;
      }
      
      public function gotoGetRewardIcon() : void
      {
         this.isButtonModel = false;
         this.removeEvent();
         this.buttonmc.filters = null;
         this.buttonmc.gotoAndStop(this.buttonmc.totalFrames);
      }
      
      override public function set isButtonModel(param1:Boolean) : void
      {
         buttonmc.useHandCursor = param1;
         buttonmc.buttonMode = param1;
         buttonmc.mouseEnabled = param1;
         buttonmc.mouseChildren = param1;
         _isButtonModel = param1;
      }
      
      public function noEnable(param1:int = 1) : void
      {
         var time:int = param1;
         buttonIsEnabled(false);
         if(time > 0)
         {
            setTimeout(function():void
            {
               buttonIsEnabled(true);
            },time * 1000);
         }
      }
      
      override public function buttonIsEnabled(param1:Boolean) : void
      {
         var _loc2_:Array = null;
         var _loc3_:ColorMatrixFilter = null;
         isButtonModel = param1;
         this.removeEvent();
         if(param1 == true)
         {
            this.addEvent();
            buttonmc.filters.length = 0;
            buttonmc.filters = null;
            _isGray = false;
         }
         else
         {
            _loc2_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc3_ = new ColorMatrixFilter(_loc2_);
            buttonmc.filters = [_loc3_];
            _isGray = true;
            this.closeLongKeyDown();
         }
      }
      
      override public function set currentStatc(param1:String) : void
      {
         _currentStatc = param1;
         if(param1 == "button-up")
         {
            currentFrame = 1;
         }
         else if(param1 == "button-over")
         {
            if(isGray == false)
            {
               currentFrame = 2;
            }
         }
         else if(param1 == "button-down")
         {
            if(isGray == false)
            {
               currentFrame = 3;
            }
         }
      }
      
      public function get isGray() : Boolean
      {
         return _isGray;
      }
      
      public function get hasIcon() : Boolean
      {
         return _hasIcon;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(buttonmc)
         {
            buttonmc.visible = param1;
         }
      }
      
      public function get mcname() : String
      {
         return buttonmc.name;
      }
      
      public function getIcon() : DisplayObject
      {
         return icon;
      }
      
      public function setLabel(param1:BasicLabel) : void
      {
         basicLabel = param1;
      }
      
      public function getLabel() : BasicLabel
      {
         return basicLabel;
      }
      
      public function setText(param1:String, param2:int = 18) : void
      {
         if(txt == null)
         {
            txt = TextManager.createTextField(0,0,buttonmc.width,26,"center",param2);
            txt.text = param1;
            txt.y = buttonmc.height - txt.textHeight >> 1;
            buttonmc.addChild(txt);
         }
      }
      
      public function gotoStop(param1:int, param2:Boolean = false) : void
      {
         if(buttonmc)
         {
            buttonmc.gotoAndStop(param1);
            if(param2)
            {
               this.isButtonModel = false;
               this.removeEvent();
            }
         }
      }
   }
}

