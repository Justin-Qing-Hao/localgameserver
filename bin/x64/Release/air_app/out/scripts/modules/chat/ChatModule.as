package modules.chat
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.BasicModule;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class ChatModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var main:MovieClip;
      
      private var btnControl:BtnControl;
      
      private var selectIndex:int = 0;
      
      private var btnNum:int = 3;
      
      private var mcMoreBtn:McMoreButton;
      
      private var hideX:int = -265;
      
      private var redIcon:Sprite;
      
      public function ChatModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         main = mainPanel["main"];
         this.addChildAt(mainPanel,0);
         this.setPosition(0,-40);
         super.render();
         this.x = hideX;
         redIcon = BasicUI.getCircle(4,16711680,12,18);
         redIcon.visible = false;
         createButton();
      }
      
      private function createButton() : void
      {
         var _loc1_:int = 0;
         btnControl = new BtnControl(main,btnNum);
         btnControl.setIndex(selectIndex);
         btnControl.newAddEventListener("event-click",onClick);
         var _loc2_:Array = [];
         _loc1_ = 0;
         while(_loc1_ < btnNum)
         {
            _loc2_.push("btn1" + _loc1_);
            _loc1_++;
         }
         tabbar = getMcTabBar(_loc2_,main);
         tabbar.tabbarIndex = 0;
         mcMoreBtn = createMcMoreButton("btnChat",mainPanel);
         mcMoreBtn.currentPage = 1;
         mcMoreBtn.buttonmc.addChild(redIcon);
      }
      
      override protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         selectIndex = tabbar.tabbarIndex;
         if(selectIndex != 0)
         {
            btnControl.changeIndex(selectIndex);
         }
         this.newDispatchEvent("change",selectIndex);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(tabbar.tabbarIndex != 0)
         {
            selectIndex = _loc2_;
            tabbar.tabbarIndex = selectIndex;
            this.newDispatchEvent("change",selectIndex);
         }
         else
         {
            this.newDispatchEvent("change",_loc2_,"only");
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcMoreBtn.currentPage = 1 - mcMoreBtn.currentPage;
         redIcon.visible = false;
         if(mcMoreBtn.currentPage == 0)
         {
            this.x = 0;
         }
         else
         {
            this.x = hideX;
         }
         this.newDispatchEvent("change",null,"showChat");
      }
      
      public function checkIsShowRedIcon() : void
      {
         if(this.x == hideX)
         {
            redIcon.visible = true;
         }
      }
      
      public function setVisible(param1:Boolean) : void
      {
         main.visible = param1;
      }
      
      public function get mainMc() : MovieClip
      {
         return main;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import modules.basic.BasicView;
import modules.utils.Unify;

class BtnControl extends BasicView
{
   
   private var btns:Array = [];
   
   private var selectIndex:int;
   
   public function BtnControl(param1:MovieClip, param2:int)
   {
      var _loc4_:int = 0;
      var _loc3_:SimpleButton = null;
      super();
      this.mainPanel = param1;
      _loc4_ = 1;
      while(_loc4_ < param2)
      {
         _loc3_ = param1["btn2" + _loc4_];
         _loc3_.addEventListener("click",onClick);
         btns.push(_loc3_);
         _loc4_++;
      }
      setIndex(1);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc4_:int = 0;
      var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
      var _loc2_:int = int(btns.indexOf(_loc3_));
      if(_loc2_ != 0)
      {
         setIndex(_loc2_);
         _loc4_ = int(getIndexByName(_loc3_));
         this.newDispatchEvent("event-click",_loc4_);
      }
      else
      {
         Unify.show(btns);
      }
   }
   
   private function changePos() : void
   {
      Unify.hide(btns);
      Unify.show(btns[0]);
   }
   
   private function getIndexByName(param1:Object) : int
   {
      return int(param1.name.substr(4,1));
   }
   
   public function changeIndex(param1:int) : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      _loc3_ = 0;
      while(_loc3_ < btns.length)
      {
         _loc2_ = int(getIndexByName(btns[_loc3_]));
         if(param1 == _loc2_)
         {
            setIndex(_loc3_);
         }
         _loc3_++;
      }
   }
   
   public function setIndex(param1:int) : void
   {
      var _loc3_:SimpleButton = null;
      var _loc5_:Number = NaN;
      this.selectIndex = param1;
      var _loc2_:SimpleButton = btns[param1];
      if(param1 != 0)
      {
         btns.splice(param1,1);
         _loc3_ = btns[0];
         _loc5_ = _loc3_.x;
         var _loc4_:int = _loc3_.y;
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y;
         _loc2_.x = _loc5_;
         _loc2_.y = _loc4_;
         btns.unshift(_loc2_);
         changePos();
      }
      else
      {
         changePos();
      }
   }
   
   public function removeEvent() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < btns.length)
      {
         btns[_loc1_].removeEventListener("click",onClick);
         _loc1_++;
      }
   }
}
