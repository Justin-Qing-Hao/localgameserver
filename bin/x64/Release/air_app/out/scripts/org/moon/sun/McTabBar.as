package org.moon.sun
{
   import flash.display.MovieClip;
   import org.moon.TabBar;
   import org.moon.basic.BasicButton;
   
   public class McTabBar extends TabBar
   {
      
      private var btnWidth:int = 0;
      
      public function McTabBar()
      {
         super();
      }
      
      public function addMcItem(param1:McButton) : void
      {
         var _loc2_:int = int(buttons.length);
         param1.name = "index-" + _loc2_;
         param1.newAddEventListener("event-up",onHandlerEvent);
         buttons.push(param1);
      }
      
      public function addClassItem(param1:Class, param2:Class, param3:int = 2) : void
      {
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:McButton = null;
         var _loc9_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         if(param3 > 1)
         {
            _loc11_ = 0;
            while(_loc11_ < param3)
            {
               _loc10_ = _loc11_ + 1;
               _loc8_ = new McButton();
               _loc9_ = new param1();
               _loc4_ = new param2();
               _loc4_.gotoAndStop(_loc10_);
               _loc8_.buttonmc = _loc9_;
               _loc8_.addIcon(_loc4_);
               _loc8_.name = "index-" + _loc11_;
               btnWidth = _loc9_.width + gad;
               _loc9_.x = btnWidth * _loc11_;
               _loc8_.newAddEventListener("event-up",onHandlerEvent);
               buttons.push(_loc8_);
               this.addChild(_loc9_);
               if(_loc10_ >= 10)
               {
                  _loc6_ = new param2();
                  _loc8_.addIcon(_loc6_);
                  _loc5_ = _loc10_ / 10;
                  _loc7_ = _loc10_ % 10;
                  _loc7_ = _loc7_ == 0 ? 10 : _loc7_;
                  _loc4_.gotoAndStop(_loc5_);
                  _loc6_.gotoAndStop(_loc7_);
                  _loc4_.x = -5;
                  _loc6_.x = 5;
               }
               _loc11_++;
            }
         }
      }
      
      public function removeMcItem(param1:int) : void
      {
         removeBtnEvent(param1);
         buttons.splice(param1,1);
      }
      
      public function removeBtnEvent(param1:int) : void
      {
         var _loc2_:McButton = getMcButtonByIndex(param1);
         _loc2_.removeEvent();
         _loc2_.isButtonModel = false;
         _loc2_.currentStatc = "button-up";
      }
      
      public function addBtnEvent(param1:int) : void
      {
         var _loc2_:McButton = getMcButtonByIndex(param1);
         _loc2_.addEvent();
         _loc2_.isButtonModel = true;
         _loc2_.currentStatc = "button-up";
      }
      
      public function setCenterMove(param1:int, param2:int) : void
      {
         var _loc3_:int = btnWidth * buttons.length;
         this.x = param1 - (_loc3_ >> 1);
         this.y = param2;
      }
      
      public function getButtons() : Vector.<BasicButton>
      {
         return buttons;
      }
      
      public function getMcButtonByIndex(param1:int) : McButton
      {
         return buttons[param1] as McButton;
      }
      
      public function addAllEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < buttons.length)
         {
            buttons[_loc1_].removeEvent();
            buttons[_loc1_].addEvent();
            buttons[_loc1_].isButtonModel = true;
            buttons[_loc1_].currentStatc = "button-up";
            _loc1_++;
         }
      }
      
      public function removeAllEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < buttons.length)
         {
            buttons[_loc1_].removeEvent();
            buttons[_loc1_].isButtonModel = false;
            buttons[_loc1_].currentStatc = "button-up";
            _loc1_++;
         }
      }
      
      public function get totalPage() : int
      {
         return buttons.length;
      }
   }
}

