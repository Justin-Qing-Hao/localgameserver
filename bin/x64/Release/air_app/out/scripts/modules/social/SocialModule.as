package modules.social
{
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.social.model.SocialProxy;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class SocialModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var mcMoreBtn:McMoreButton;
      
      private var littleRed:Sprite;
      
      private var txtShow:TextField;
      
      public function SocialModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         var _loc2_:Array = ["btn1","btn2","btn3"];
         var _loc3_:Array = ["hy","tm","st"];
         tabbar = getMcTabBar(_loc2_);
         tabbar.tabbarIndex = 0;
         SocialProxy.btnIndex = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = mainPanel[_loc2_[_loc4_]];
            _loc1_.icon.gotoAndStop(_loc3_[_loc4_]);
            if(_loc4_ >= 2)
            {
               _loc1_.visible = false;
            }
            if(_loc3_[_loc4_] == "tm")
            {
               if(UnionManager.getIns().myUnionId == "")
               {
                  _loc1_.visible = false;
               }
            }
            _loc4_++;
         }
         mcMoreBtn = createMcMoreButton("btn_gx");
         txtShow = createTextField(794,564,136,23,"left",16,0);
         txtShow.text = "只显示在线";
         littleRed = BasicUI.getLittleRed();
         littleRed.visible = 0;
         mainPanel.addChild(littleRed);
         littleRed.x = mainPanel["btnAddFriend"].x + 3;
         littleRed.y = mainPanel["btnAddFriend"].y + 3;
         updateSocail();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1088);
      }
      
      public function updateSocail() : void
      {
         if(SocialManager.getIns().hasNewFriendRequest)
         {
            littleRed.visible = true;
         }
         else
         {
            littleRed.visible = false;
         }
      }
      
      public function updateType(param1:Object) : void
      {
         if(param1)
         {
            Unify.hide(littleRed,txtShow);
            this.hides(["btnAddFriend","btn_gx"]);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         SocialProxy.btnIndex = tabbar.tabbarIndex;
         this.newDispatchEvent("event-click",tabbar.tabbarIndex);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcMoreBtn.currentPage = 1 - mcMoreBtn.currentPage;
         this.newDispatchEvent("change",mcMoreBtn.currentPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

