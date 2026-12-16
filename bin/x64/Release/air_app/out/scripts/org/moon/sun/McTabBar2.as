package org.moon.sun
{
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   
   public class McTabBar2 extends BasicBar
   {
      
      protected var _tabbarIndex:int = 0;
      
      public var isMoreSelete:Boolean = false;
      
      public var isOneSelect:Boolean = false;
      
      public function McTabBar2()
      {
         super();
      }
      
      public function addMcItem(param1:McTabButton) : void
      {
         var _loc2_:int = int(buttons.length);
         param1.name = "index-" + _loc2_;
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onHandlerEvent);
         buttons.push(param1);
      }
      
      protected function onHandlerEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         selectButton(buttons.indexOf(_loc2_));
      }
      
      protected function selectButton(param1:int) : void
      {
         var _loc2_:McTabButton = null;
         var _loc3_:int = 0;
         if(param1 >= buttons.length)
         {
            trace("====================索引超过========================");
            return;
         }
         if(param1 >= 0)
         {
            if(isMoreSelete == false)
            {
               _loc3_ = 0;
               while(_loc3_ < buttons.length)
               {
                  _loc2_ = buttons[_loc3_];
                  _loc2_.removeEvent();
                  if(_loc3_ != param1)
                  {
                     _loc2_.currentPage = 0;
                     _loc2_.addEvent();
                     _loc2_.isButtonModel = true;
                  }
                  else
                  {
                     _loc2_.isButtonModel = false;
                  }
                  _loc3_++;
               }
               _loc2_ = buttons[param1];
               _tabbarIndex = param1;
            }
            if(isOneSelect == true)
            {
               _loc3_ = 0;
               while(_loc3_ < buttons.length)
               {
                  _loc2_ = buttons[_loc3_];
                  if(_loc3_ != param1)
                  {
                     _loc2_.currentPage = 0;
                  }
                  _loc3_++;
               }
               _loc2_ = buttons[param1];
               _tabbarIndex = param1;
            }
            else
            {
               _loc2_ = buttons[param1];
            }
            this.newDispatchEvent("change",this.tabbarIndex,_loc2_.currentPage);
         }
      }
      
      public function get tabbarIndex() : int
      {
         return _tabbarIndex;
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         var _loc2_:McTabButton = null;
         _loc2_ = buttons[param1];
         _loc2_.currentPage = 1;
         if(this.isMoreSelete)
         {
            this.newDispatchEvent("change",param1,_loc2_.currentPage);
         }
         else
         {
            this.selectButton(param1);
         }
      }
      
      public function get basicButtons() : Vector.<BasicButton>
      {
         return buttons;
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McTabButton = null;
         _loc2_ = 0;
         while(_loc2_ < basicButtons.length)
         {
            _loc1_ = basicButtons[_loc2_];
            _loc1_.removeEvent();
            _loc1_.addEvent();
            _loc1_.isButtonModel = true;
            _loc1_.currentPage = 0;
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:BasicButton = null;
         var _loc2_:int = 0;
         if(buttons)
         {
            _loc2_ = 0;
            while(_loc2_ < buttons.length)
            {
               _loc1_ = buttons[_loc2_];
               if(_loc1_.buttonmc)
               {
                  if(_loc1_.buttonmc.parent)
                  {
                     _loc1_.buttonmc.parent.removeChild(_loc1_.buttonmc);
                  }
               }
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("event-up",onHandlerEvent);
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         super.dispose();
      }
   }
}

