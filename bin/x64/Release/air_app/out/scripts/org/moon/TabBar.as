package org.moon
{
   import modules.utils.Unify;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   
   public class TabBar extends BasicBar
   {
      
      protected var _tabbarIndex:int;
      
      protected var btnNoEvents:Array = [];
      
      protected var closes:Array = [];

      public function TabBar()
      {
         super();
      }
      
      public function setBtnNoEvents(param1:Array) : void
      {
         this.btnNoEvents = param1;
      }
      
      public function setCloses(param1:Array) : void
      {
         this.closes = param1;
      }

      public function addItem(param1:BasicButton) : void
      {
         var _loc2_:BasicButton = param1;
         var _loc3_:int = int(buttons.length);
         _loc2_.name = "index-" + _loc3_;
         this.addChild(_loc2_);
         if(_loc3_ > 0)
         {
            _loc2_.x = buttons[_loc3_ - 1].x + buttons[_loc3_ - 1].width + gad;
         }
         _loc2_.newAddEventListener("event-up",onHandlerEvent);
         buttons.push(_loc2_);
      }
      
      protected function onHandlerEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         selectButton(buttons.indexOf(_loc2_));
      }
      
      protected function selectButton(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BasicButton = null;
         if(param1 >= buttons.length)
         {
            trace("====================索引超过========================");
            return;
         }
         if(closes.indexOf(param1) > -1)
         {
            Unify.alert(0,"功能暂未开放");
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < buttons.length)
         {
            buttons[_loc4_].removeEvent();
            if(btnNoEvents.indexOf(_loc4_) == -1)
            {
               buttons[_loc4_].addEvent();
               buttons[_loc4_].isButtonModel = true;
               buttons[_loc4_].currentStatc = "button-up";
            }
            _loc4_++;
         }
         if(param1 >= 0)
         {
            _loc3_ = buttons[param1];
            _loc3_.removeEvent();
            _loc3_.isButtonModel = false;
            _loc3_.currentStatc = "button-down";
            _tabbarIndex = int(_loc3_.name.split("-")[1]);
            if(param2)
            {
               this.newDispatchEvent("change",this.tabbarIndex);
            }
         }
      }
      
      public function get tabbarIndex() : int
      {
         return _tabbarIndex;
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         _tabbarIndex = param1;
         if(buttons.length > 0)
         {
            selectButton(_tabbarIndex);
         }
         else
         {
            this.newDispatchEvent("change",0);
         }
      }
      
      public function setTabbarIndexNoEvent(param1:int) : void
      {
         _tabbarIndex = param1;
         if(buttons.length > 0)
         {
            selectButton(_tabbarIndex,false);
         }
      }
      
      public function setAllCanSelect() : void
      {
         selectButton(-1,false);
      }
      
      public function setTabbarHasNoEvent(param1:*, param2:Boolean) : void
      {
         var _loc3_:BasicButton = null;
         var _loc4_:int = 0;
         if(param1 >= 0 && param1 < buttons.length)
         {
            _loc3_ = buttons[param1];
            _loc3_.buttonmc.gotoAndStop(1);
            _loc3_.removeEvent();
            _loc3_.isButtonModel = param2;
            if(param2 == true)
            {
               _loc3_.addEvent();
               _loc4_ = btnNoEvents.indexOf(param1);
               if(_loc4_ >= 0)
               {
                  btnNoEvents.splice(_loc4_,1);
               }
            }
            else
            {
               _loc4_ = btnNoEvents.indexOf(param1);
               if(_loc4_ == -1)
               {
                  btnNoEvents.push(param1);
               }
            }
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

