package modules.growthChallenge
{
   import com.ywxgame.models.manager.GrowthManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import modules.BasicModule;
   import modules.utils.Unify;
   
   public class GrowthChallengeModule extends BasicModule
   {
      
      private var menuBtns:Array = [];
      
      private var btnCount:int = 5;
      
      public var content:MovieClip;
      
      public function GrowthChallengeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MenuBtn = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         content = this.getMc("content");
         _loc2_ = 0;
         while(_loc2_ < btnCount)
         {
            _loc1_ = new MenuBtn(this.moduleName,_loc2_);
            _loc1_.addEventListener("click",onClick);
            if(GrowthManager.getIns().setButtonHide(_loc2_) == false)
            {
               this.addChild(_loc1_);
               this.menuBtns.push(_loc1_);
            }
            _loc2_++;
         }
         if(menuBtns.length > 0)
         {
            Unify.displayRank(menuBtns,1,10,20,16,156);
            this.onSelect(menuBtns[0].index);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:MenuBtn = param1.currentTarget as MenuBtn;
         this.onSelect(_loc2_.index);
      }
      
      private function onSelect(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MenuBtn = null;
         _loc3_ = 0;
         while(_loc3_ < menuBtns.length)
         {
            _loc2_ = menuBtns[_loc3_];
            if(_loc2_.index == param1)
            {
               _loc2_.secondFrame();
            }
            else
            {
               _loc2_.fristFrame();
            }
            _loc3_++;
         }
         this.newDispatchEvent("change",param1);
      }
      
      public function updateRedPoint() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MenuBtn = null;
         _loc2_ = 0;
         while(_loc2_ < menuBtns.length)
         {
            _loc1_ = menuBtns[_loc2_];
            _loc1_.updateRedPoint();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.GrowthManager;
import flash.display.MovieClip;
import modules.basic.BasicView;

class MenuBtn extends BasicView
{
   
   private var label:MovieClip;
   
   public var index:int = 0;
   
   public var redPoint:MovieClip;
   
   public function MenuBtn(param1:String, param2:int)
   {
      super();
      this.moduleName = param1;
      this.useHandCursor = true;
      this.buttonMode = true;
      mainPanel = this.addMovieClip("menuBtn");
      label = this.addMovieClip("menuLabel");
      label.x = 22;
      label.y = 14;
      redPoint = this.getMc("redPoint");
      redPoint.visible = false;
      this.index = param2;
      fristFrame();
      updateRedPoint();
   }
   
   public function fristFrame() : void
   {
      mainPanel.gotoAndStop(1);
      label.gotoAndStop(this.index * 2 + 1);
   }
   
   public function secondFrame() : void
   {
      label.gotoAndStop(this.index * 2 + 2);
      mainPanel.gotoAndStop(4);
   }
   
   public function updateRedPoint() : void
   {
      switch(int(index))
      {
         case 0:
            redPoint.visible = GrowthManager.getIns().red_0;
            break;
         case 1:
            redPoint.visible = GrowthManager.getIns().red_1;
            break;
         case 2:
            redPoint.visible = GrowthManager.getIns().red_2;
            break;
         case 3:
            redPoint.visible = GrowthManager.getIns().red_3;
            break;
         case 4:
            redPoint.visible = GrowthManager.getIns().red_4;
      }
   }
}
