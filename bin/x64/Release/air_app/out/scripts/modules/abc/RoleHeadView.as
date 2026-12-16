package modules.abc
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.RoleLoad;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class RoleHeadView extends BasicView
   {
      
      private var _p1mc:McButton;
      
      private var _p2mc:McButton;
      
      private var headMcButtons:Vector.<McButton> = new Vector.<McButton>();
      
      private var headTabBar:McTabBar;
      
      public function RoleHeadView(param1:Point, param2:Point)
      {
         super();
         initPlayerHead(param1,param2);
         createHeadTabBar();
      }
      
      protected function createHeadTabBar() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:McButton = null;
         if(headMcButtons.length == 2)
         {
            headTabBar = new McTabBar();
            _loc3_ = 0;
            while(_loc3_ < headMcButtons.length)
            {
               _loc2_ = headMcButtons[_loc3_].buttonmc;
               _loc1_ = new McButton();
               _loc1_.buttonmc = _loc2_;
               headTabBar.addMcItem(_loc1_);
               _loc3_++;
            }
            headTabBar.tabbarIndex = 0;
            headTabBar.newAddEventListener("change",onTabbarChange);
         }
      }
      
      protected function removeHead() : void
      {
         if(headTabBar)
         {
            headTabBar.newRemoveEventListener("change",onTabbarChange);
            headTabBar.dispose();
            headTabBar = null;
         }
         if(_p1mc)
         {
            _p1mc.removeFromParent(true);
            _p1mc = null;
         }
         if(_p2mc)
         {
            _p2mc.removeFromParent(true);
            _p2mc = null;
         }
         if(headMcButtons)
         {
            headMcButtons.length = 0;
            headMcButtons = null;
         }
      }
      
      protected function initPlayerHead(param1:Point = null, param2:Point = null) : void
      {
         removeHead();
         _p1mc = new McButton();
         _p1mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
         _p1mc.buttonmc.pMc.stop();
         _p1mc.buttonmc.x = param1.x;
         _p1mc.buttonmc.y = param1.y;
         _p1mc.name = "0";
         addChild(_p1mc.buttonmc);
         addHead(_p1mc.buttonmc,UserModelManager.getIns().playerUserVo1);
         if(UserModelManager.getIns().playerUserVo2 && param2)
         {
            _p2mc = new McButton();
            _p2mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
            _p2mc.buttonmc.pMc.gotoAndStop(2);
            _p2mc.buttonmc.x = param2.x;
            _p2mc.buttonmc.y = param2.y;
            _p2mc.name = "1";
            addHead(_p2mc.buttonmc,UserModelManager.getIns().playerUserVo2);
            addChild(_p2mc.buttonmc);
         }
         headMcButtons = new Vector.<McButton>();
         headMcButtons.push(_p1mc);
         if(_p2mc)
         {
            headMcButtons.push(_p2mc);
            _p2mc.buttonmc.pMc.visible = false;
         }
         _p1mc.buttonmc.pMc.visible = false;
      }
      
      protected function addHead(param1:MovieClip, param2:UserVO) : void
      {
         var _loc5_:int = param2.charId;
         var _loc6_:MovieClip = MaterialManager.getIns().getMovieClip("role_circle_head");
         var _loc3_:int = 2000 + int(String(_loc5_).substr(3,1));
         var _loc4_:RoleLoad = new RoleLoad();
         _loc4_.isCenter = true;
         _loc4_.setIdAndName(_loc3_,"head");
         param1.roleIcon = _loc4_;
         _loc6_.addChild(_loc4_);
         param1.roleMc.addChild(_loc6_);
         var _loc7_:TextField = TextManager.createTextField(1,61,24,21,"center",14,16777215);
         _loc7_.text = "" + param2.level;
         _loc7_.name = "level";
         param1.addChild(_loc7_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",headTabBar.tabbarIndex);
      }
      
      public function get P1() : McButton
      {
         return _p1mc;
      }
      
      public function get P2() : McButton
      {
         return _p2mc;
      }
      
      public function setOnlyShowP1() : void
      {
         if(_p2mc)
         {
            _p2mc.buttonmc.visible = false;
         }
         if(headTabBar)
         {
            headTabBar.newRemoveEventListener("change",onTabbarChange);
            headTabBar.dispose();
            headTabBar = null;
         }
         addMcBtnEvent(_p1mc);
      }
      
      public function setP1Level(param1:int) : void
      {
         var _loc2_:TextField = _p1mc.buttonmc.getChildByName("level") as TextField;
         _loc2_.text = "" + param1;
      }
      
      public function setP2Level(param1:int) : void
      {
         var _loc2_:TextField = _p2mc.buttonmc.getChildByName("level") as TextField;
         _loc2_.text = "" + param1;
      }
      
      public function setP1RoleIcon(param1:*) : void
      {
         _p1mc.buttonmc.roleIcon.setIdAndName(param1,"head");
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",0);
      }
      
      public function updateLevel() : void
      {
         var _loc1_:TextField = _p1mc.buttonmc.getChildByName("level") as TextField;
         _loc1_.text = "" + UserModelManager.getIns().playerUserVo1.level;
         if(_p2mc)
         {
            _loc1_ = _p2mc.buttonmc.getChildByName("level") as TextField;
            _loc1_.text = "" + UserModelManager.getIns().playerUserVo2.level;
         }
      }
      
      public function set selectIndex(param1:int) : void
      {
         if(headTabBar)
         {
            headTabBar.tabbarIndex = param1;
         }
      }
      
      public function removeEventTabbar() : void
      {
         if(headTabBar)
         {
            headTabBar.newRemoveEventListener("change",onTabbarChange);
            headTabBar.removeAllEvent();
         }
      }
      
      override public function dispose() : void
      {
         removeHead();
      }
   }
}

