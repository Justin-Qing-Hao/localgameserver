package modules.growthChallenge.view
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import models.vo.module.NewPlayerTaskVo;
   import modules.basic.BasicView;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class GCNewPlayerView extends BasicView
   {
      
      private var totalDay:int;
      
      private var tabbar:McTabBar;
      
      public var content:MovieClip;
      
      public function GCNewPlayerView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "growthChallenge";
         mainPanel = addMovieClipAt("NewPlayer");
         content = this.getMc("content");
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         super.render();
         tabbar = new McTabBar();
         totalDay = CommonConfig.newPlayerTask;
         _loc3_ = 0;
         while(_loc3_ < totalDay)
         {
            _loc1_ = this.createMcButton(null,null,"mainItem");
            _loc1_.buttonmc.icon.gotoAndStop(_loc3_ + 1);
            tabbar.addMcItem(_loc1_);
            _loc3_++;
         }
         _loc1_ = this.createMcButton(null,null,"mainItem");
         _loc1_.buttonmc.icon.gotoAndStop(_loc1_.buttonmc.icon.totalFrames);
         _loc1_.buttonmc.getIcon.visible = false;
         tabbar.addMcItem(_loc1_);
         Unify.displayRank(tabbar.buttonmcs,1,0,2,182,128);
         tabbar.newAddEventListener("change",onTabbarChange);
         var _loc2_:int = TaskManager.getIns().getNewPlayerCurrDay() - 1;
         if(_loc2_ >= totalDay)
         {
            _loc2_ = totalDay - 1;
         }
         tabbar.tabbarIndex = _loc2_;
         updateGetIcon();
      }
      
      public function updateGetIcon() : void
      {
         var _loc9_:int = 0;
         var _loc2_:McButton = null;
         var _loc4_:int = 0;
         var _loc8_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:NewPlayerTaskVo = null;
         var _loc6_:TaskDataVo = null;
         var _loc1_:Object = NewPlayerTaskProxy.datas;
         _loc9_ = 0;
         while(_loc9_ < tabbar.totalPage - 1)
         {
            _loc2_ = tabbar.getMcButtonByIndex(_loc9_);
            _loc2_.buttonmc.getIcon.visible = false;
            _loc4_ = _loc9_ + 1;
            _loc8_ = _loc1_[_loc4_];
            _loc3_ = int(_loc8_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc7_ = _loc8_[_loc5_];
               _loc6_ = TaskManager.getIns().getGrowthCollectTask(_loc7_.id);
               if(_loc6_ && _loc6_.status == 2)
               {
                  _loc2_.buttonmc.getIcon.visible = true;
                  break;
               }
               _loc5_++;
            }
            _loc9_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",tabbar.tabbarIndex + 1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

