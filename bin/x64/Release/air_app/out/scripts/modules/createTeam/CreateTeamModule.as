package modules.createTeam
{
   import com.ywxgame.face.IData;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CreateTeamModule extends BasicModule implements IData
   {
      
      private var tabbar:McTabBar;
      
      public function CreateTeamModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         tabbar = getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(initData.localData != null)
         {
            tabbar.tabbarIndex = initData.localData;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("DIFFICULTY",tabbar.tabbarIndex);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = int(param1);
         if(_loc2_ > 0)
         {
            Unify.hide(mainPanel["btn2"]);
            mainPanel["btn1"].gotoAndStop(3 + _loc2_);
            mainPanel["btn1"].buttonMode = false;
            mainPanel["btn1"].mouseEnabled = false;
         }
         else
         {
            Unify.show(mainPanel["btn2"]);
            mainPanel["btn1"].gotoAndStop(1);
            mainPanel["btn1"].buttonMode = true;
            mainPanel["btn1"].mouseEnabled = true;
            if(tabbar.tabbarIndex == 0)
            {
               mainPanel["btn1"].gotoAndStop(3);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

