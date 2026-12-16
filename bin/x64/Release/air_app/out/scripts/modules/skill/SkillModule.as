package modules.skill
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.DisplayObjectTips;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class SkillModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var displayTips:DisplayObjectTips;
      
      private var effects:Dictionary = new Dictionary();
      
      public function SkillModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
         tabbar = getMcTabBar(["btn1","btn2"],mainPanel);
         tabbar.tabbarIndex = 0;
         displayTips = new DisplayObjectTips();
         displayTips.addEvent(mainPanel["btn_wcs"],206);
         this.hide("btn3");
         this.imageIsGray(mainPanel["btn3"],true);
         displayTips.addEvent(mainPanel["btn3"],850);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(995);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function addEffect(param1:String) : void
      {
         var _loc3_:Class = null;
         var _loc2_:MovieClip = null;
         removeEffect(param1);
         if(effects[param1] == null)
         {
            _loc3_ = getClassByAssetName("effect","toolScene");
            _loc2_ = new _loc3_() as MovieClip;
            effects[param1] = _loc2_;
            effects[param1].x = mainPanel[param1].x + 6;
            effects[param1].y = mainPanel[param1].y;
            MovieClip(effects[param1]).mouseEnabled = false;
            mainPanel.addChild(effects[param1]);
         }
      }
      
      public function removeEffect(param1:String) : void
      {
         if(effects[param1])
         {
            mainPanel.removeChild(effects[param1]);
            effects[param1] = null;
            delete effects[param1];
         }
      }
      
      override public function dispose() : void
      {
         if(displayTips)
         {
            displayTips.dispose();
            displayTips = null;
         }
         super.dispose();
      }
   }
}

