package modules.maxYearTogether
{
   import com.ywxgame.models.manager.MaxYearManager;
   import flash.display.MovieClip;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MaxYearTogetherModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var names:Array = [];
      
      public function MaxYearTogetherModule()
      {
         super();
      }
      
      override protected function initModuleName() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
      }
      
      override protected function render() : void
      {
         var _loc1_:int = 0;
         super.render();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            names.push("btn_" + _loc1_);
            _loc1_++;
         }
         tabbar = this.getMcTabBar(names);
         tabbar.tabbarIndex = 0;
         this.createTitleText(395,555,300,Unify.getEndTime(MaxYearManager.getIns().activityVo),0,"center",18,16772020,true,7536640);
         this.updateRedPoint();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function updateRedPoint() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [MaxYearManager.getIns().redPointWang,MaxYearManager.getIns().redPointBailong,MaxYearManager.getIns().redPointYutu,MaxYearManager.getIns().redPointPixiu,MaxYearManager.getIns().redPointJizi];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            this.redPointUpdate(mainPanel[names[_loc2_]],_loc1_[_loc2_],12,8);
            _loc2_++;
         }
      }
      
      public function get container() : MovieClip
      {
         return this.getMc("container");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

