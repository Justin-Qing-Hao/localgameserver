package modules.task
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.ActivityManager;
   import models.vo.module.ActivityCommon;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TaskModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var noDataMc:MovieClip;
      
      private var red1:Sprite;
      
      private var red2:Sprite;
      
      private var red3:Sprite;
      
      public function TaskModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Sprite = null;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         var _loc2_:Array = ["btn_main","btn_branch","btn_day","btn_version","btn_wanted"];
         tabbar = getMcTabBar(_loc2_,mainPanel);
         if(TaskManager.getIns().showMain().length > 0)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            TaskManager.getIns().type = 1;
            if(TaskManager.getIns().current.length > 0)
            {
               tabbar.tabbarIndex = 1;
            }
            else
            {
               tabbar.tabbarIndex = 2;
            }
         }
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc1_ = Unify.redSprite;
            _loc1_.x = 3;
            _loc1_.y = 3;
            mainPanel[_loc2_[_loc3_]].addChild(_loc1_);
            if(_loc3_ == 1)
            {
               red1 = _loc1_;
            }
            else if(_loc3_ == 2)
            {
               red2 = _loc1_;
            }
            else if(_loc3_ == 3)
            {
               red3 = _loc1_;
            }
            _loc3_++;
         }
         Unify.hide(mainPanel["btn_wanted"]);
         noDataMc = getMovieClip("noDataMc");
         hideShowNoData();
         this.updateRed();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = tabbar.tabbarIndex;
         var _loc3_:McButton = tabbar.getMcButtonByIndex(_loc2_);
         switch(_loc3_.mcname.split("_")[1])
         {
            case "main":
               _loc4_ = 0;
               break;
            case "branch":
               _loc4_ = 1;
               break;
            case "version":
               _loc4_ = 4;
               break;
            case "day":
               _loc4_ = 2;
               break;
            case "wanted":
               _loc4_ = 3;
         }
         TaskManager.getIns().type = _loc4_;
         this.newDispatchEvent("change",_loc4_);
      }
      
      public function hideShowNoData() : void
      {
         if(noDataMc)
         {
            if(TaskManager.getIns().current.length == 0)
            {
               this.addChild(noDataMc);
            }
            else if(this.contains(noDataMc))
            {
               this.removeChild(noDataMc);
            }
         }
      }
      
      public function updateRed() : void
      {
         if(red1)
         {
            red1.visible = TaskManager.getIns().checkBranch();
         }
         if(red2)
         {
            red2.visible = !ActivityManager.getIns().getDataOtherState(ActivityCommon.dayTaskRedPoint) && TaskManager.getIns().checkDay();
         }
         if(red3)
         {
            red3.visible = TaskManager.getIns().checkVersion();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

