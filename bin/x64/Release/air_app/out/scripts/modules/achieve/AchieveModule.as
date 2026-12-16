package modules.achieve
{
   import com.ywxgame.models.manager.AchieveManager;
   import flash.display.Sprite;
   import localachievement.AchievementBridge;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class AchieveModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var reds:Array = [];
      
      public function AchieveModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = this.getMcTabBar(["topBtn1","topBtn2"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1098);
         updateRed();
         AchievementBridge.panel(this.mainPanel);
      }
      
      public function updateRed() : void
      {
         var _loc1_:Sprite = null;
         while(reds.length > 0)
         {
            _loc1_ = reds.shift();
            _loc1_.parent.removeChild(_loc1_);
         }
         if(AchieveManager.getIns().checkTaskRP())
         {
            _loc1_ = Unify.redSprite;
            reds.push(_loc1_);
            tabbar.buttonmcs[0].addChild(_loc1_);
         }
         if(AchieveManager.getIns().checkRewardRP())
         {
            _loc1_ = Unify.redSprite;
            reds.push(_loc1_);
            tabbar.buttonmcs[1].addChild(_loc1_);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

