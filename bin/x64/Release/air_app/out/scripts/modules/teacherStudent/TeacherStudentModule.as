package modules.teacherStudent
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.MovieClip;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TeacherStudentModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      public function TeacherStudentModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"]);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(723);
      }
      
      public function initView() : void
      {
         tabbar.tabbarIndex = 0;
         this.setMyStudentBtn();
      }
      
      public function closeMyStudent() : void
      {
         this.setMyStudentBtn();
         tabbar.tabbarIndex = 2;
      }
      
      public function updateRed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = ["myTeacher","myStudent"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = tabbar.getMcButtonByIndex(_loc3_).buttonmc;
            if(_loc1_.red)
            {
               _loc1_.removeChild(_loc1_.red);
               _loc1_.red = null;
            }
            if(TSManager.getIns().getRedNote(_loc2_[_loc3_]))
            {
               _loc1_.red = Unify.redSprite;
               _loc1_.red.y = 17;
               _loc1_.addChild(_loc1_.red);
            }
            _loc3_++;
         }
      }
      
      private function setMyStudentBtn() : void
      {
         var _loc1_:McButton = tabbar.getMcButtonByIndex(1);
         if(TSManager.getIns().hasStudent == false)
         {
            _loc1_.buttonIsEnabled(false);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            setMyStudentBtn();
            this.newDispatchEvent("change",tabbar.tabbarIndex);
         }
      }
      
      public function setHeightIndex() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = tabbar.getMcButtonByIndex(_loc2_).buttonmc;
            this.addChild(_loc1_);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

