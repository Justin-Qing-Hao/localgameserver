package modules.addFriend
{
   import com.ywxgame.models.manager.SocialManager;
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class AddFriendModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function AddFriendModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel",0);
         super.render();
         tabbar = getMcTabBar(["btn1","btn2"]);
         if(SocialManager.getIns().hasNewFriendRequest)
         {
            tabbar.tabbarIndex = 1;
         }
         else
         {
            tabbar.tabbarIndex = 0;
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

