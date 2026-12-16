package modules.speedDevelop
{
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.module.SpeedDevelopVo;
   import modules.BasicModule;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class SpeedDevelopModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var vo:SpeedDevelopVo;
      
      private var iconLoad:IconLoad;
      
      private var reds:Array = [];
      
      public function SpeedDevelopModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         iconLoad = new IconLoad();
         mainPanel["container"].addChild(iconLoad);
         vo = SDProxy.getSDVo();
         var _loc4_:Array = vo.titleName.split(";");
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc3_ = "btn_" + _loc5_;
            _loc2_.push(_loc3_);
            _loc1_ = mainPanel[_loc3_];
            _loc1_.addChild(this.createTitleText(6,7,112,_loc4_[_loc5_]));
            _loc5_++;
         }
         tabbar = this.getMcTabBar(_loc2_);
         tabbar.tabbarIndex = 0;
         this.createTitleText(616,548,183,Unify.getEndTime(null,SDProxy.getSDVo().dropActivityId),0,"center",18,16777215);
         this.updateRed();
      }
      
      public function setTabbar(param1:int) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         iconLoad.clearData();
         var _loc2_:int = tabbar.tabbarIndex;
         this.newDispatchEvent("change",_loc2_);
      }
      
      public function updateRed() : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc1_:Sprite = null;
         _loc4_ = 0;
         while(_loc4_ < reds.length)
         {
            reds[_loc4_].parent.removeChild(reds[_loc4_]);
            _loc4_++;
         }
         reds.length = 0;
         var _loc2_:Array = ActivityManager.getIns().speedDevelopRed;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = "btn_" + _loc2_[_loc4_];
            _loc1_ = Unify.redSprite;
            mainPanel[_loc3_].addChild(_loc1_);
            reds.push(_loc1_);
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

