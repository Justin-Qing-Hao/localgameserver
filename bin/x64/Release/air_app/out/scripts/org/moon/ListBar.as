package org.moon
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class ListBar extends BasicBar
   {
      
      private var _index:int = 0;
      
      private var openButton:BasicButton;
      
      private var openBackground:Scale9Image;
      
      private var listBackground:Scale9Image;
      
      private var _openText:TextField;
      
      private var scrollBar:ScrollBar;
      
      private var scrollContainer:Sprite;
      
      private var btnClass:Class;
      
      public var scrollHeight:int = 250;
      
      public function ListBar()
      {
         super();
         modelType = "list";
         initSkin();
      }
      
      private function initSkin() : void
      {
         _openText = TextManager.createTextField(0,0,160,28,"center",20,6233605);
         openButton = new BasicButton();
         buttonDic["open"] = openButton;
      }
      
      override protected function render() : void
      {
         var _loc2_:BitmapData = null;
         if(openButton.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-list")
               {
                  for(var _loc3_:String in NameList.list[_loc1_])
                  {
                     if(_loc3_.split("-")[1] == "background")
                     {
                        _loc2_ = NameList.list[_loc1_][_loc3_];
                        listBackground = new Scale9Image(_loc2_.clone());
                        openBackground = new Scale9Image(_loc2_.clone());
                     }
                     else
                     {
                        setSkin(_loc3_,NameList.list[_loc1_][_loc3_],NameList.param[_loc1_][_loc3_]);
                     }
                  }
                  break;
               }
            }
         }
         btnClass = NameList.list["model-list"]["list-select-movieclip"];
         if(openBackground)
         {
            this.addChild(openBackground);
            openButton.x = openBackground.width;
         }
         else
         {
            openButton.x = _width;
         }
         this.addChild(openButton);
         this.addChild(_openText);
         _openText.text = data[index];
         openButton.newAddEventListener("event-up",onMouseHandler);
      }
      
      private function removeButtons() : void
      {
         var _loc1_:BasicButton = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.newRemoveEventListener("event-up",onSelectIndex);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         buttons.length = 0;
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onFollowMouse);
         }
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc3_:BasicButton = null;
         var _loc6_:MovieClip = null;
         var _loc2_:Number = NaN;
         var _loc5_:TextField = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         removeButtons();
         scrollContainer = new Sprite();
         scrollContainer.y = openHeight + 3;
         this.addChild(scrollContainer);
         _loc7_ = 0;
         while(_loc7_ < data.length)
         {
            if(_loc7_ != index)
            {
               _loc3_ = new BasicButton();
               _loc6_ = new btnClass();
               _loc3_.setSkin("button-movieclip",_loc6_,null);
               _loc2_ = _loc3_.height;
               _loc5_ = TextManager.createTextField(0,1,_width,20,"center",16,6233605);
               _loc5_.name = "txt";
               _loc3_.addChild(_loc5_);
               _loc5_.text = data[_loc7_];
               _loc3_.name = String(_loc7_);
               scrollContainer.addChild(_loc3_);
               _loc3_.width = openButton.x;
               _loc3_.y = (_loc2_ - 3) * _loc4_++;
               _loc3_.newAddEventListener("event-up",onSelectIndex);
               buttons.push(_loc3_);
            }
            scrollContainer.x = 5;
            _loc7_++;
         }
         if(scrollContainer.height > scrollHeight)
         {
            scrollContainer.y = 3;
            scrollBar = CreateComponent.createScroll(scrollContainer,_loc3_.width,openHeight,_loc3_.width,scrollHeight);
            scrollBar.isUpdateBarHeight = false;
            this.addChild(scrollBar);
         }
         this.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      private function get openHeight() : Number
      {
         if(openBackground)
         {
            return openBackground.height;
         }
         return _height;
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(!checkIsOutSide(this))
         {
            removeButtons();
         }
      }
      
      protected function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         if(param1.mouseX > 0 && param1.mouseX < param1.width)
         {
            if(param1.mouseY > 0 && param1.mouseY < param1.height)
            {
               return true;
            }
         }
         return false;
      }
      
      protected function onSelectIndex(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         index = int(_loc2_.name);
         _openText.text = data[index];
         removeButtons();
         this.newDispatchEvent("change",index);
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public function updateOpenText(param1:String, param2:int) : void
      {
         if(param2 >= 0 && param2 < _data.length)
         {
            _openText.text = param1;
            _data[param2] = param1;
         }
      }
      
      public function updateIndex(param1:int) : void
      {
         if(param1 >= 0 && param1 < _data.length)
         {
            this.index = param1;
            _openText.text = _data[param1];
         }
      }
      
      public function setOpenTextAutoSize(param1:String) : void
      {
         _openText.autoSize = param1;
         if(param1 == "left")
         {
            _openText.x = 0;
         }
      }
      
      public function get openTextValue() : String
      {
         return _openText.text;
      }
      
      override public function dispose() : void
      {
         if(buttons)
         {
            removeButtons();
            buttons = null;
         }
         openButton.newRemoveEventListener("event-up",onMouseHandler);
         super.dispose();
         _data = null;
         openButton = null;
         openBackground = null;
         listBackground = null;
         _openText = null;
      }
   }
}

