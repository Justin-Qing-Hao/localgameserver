package controllers
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Expo;
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.abc.RoleHeadView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ClickRoleHead extends ModuleCommand
   {
      
      private static var _p1mc:McButton;
      
      private static var _p2mc:McButton;
      
      private static var headTabBar:McTabBar;
      
      private static var container:Sprite;
      
      private static var moduleName:String;
      
      private static var roleHeadView:RoleHeadView;
      
      private static var _userVo:UserVO;
      
      public static var _index:int = 0;
      
      private static var headMcButtons:Vector.<McButton> = new Vector.<McButton>();
      
      public function ClickRoleHead()
      {
         super();
      }
      
      public static function get index() : int
      {
         return _index;
      }
      
      public static function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public static function get userVo() : UserVO
      {
         if(_userVo == null)
         {
            _userVo = UserModelManager.getIns().playerUserVo1;
         }
         return _userVo;
      }
      
      public static function setIndexChangeUserVo(param1:int) : void
      {
         if(param1 == 0)
         {
            _userVo = UserModelManager.getIns().playerUserVo1;
         }
         else if(param1 == 1)
         {
            _userVo = UserModelManager.getIns().playerUserVo2;
         }
      }
      
      public static function userVoSetNull() : void
      {
         _userVo = null;
      }
      
      public static function setRoleHeadShow(param1:Boolean) : void
      {
         if(roleHeadView)
         {
            roleHeadView.visible = param1;
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         "CLICK_ROLE_HEAD";
         var _loc2_:Object = param1.getBody();
         if(_loc2_.show == true)
         {
            moduleName = _loc2_.moduleName;
            if(container == null)
            {
               container = new Sprite();
               getTopLayer().addChildAt(container,0);
            }
            removeHead();
            roleHeadView = new RoleHeadView(_loc2_.p1,_loc2_.p2);
            roleHeadView.newAddEventListener("change",onChange);
            roleHeadView.selectIndex = 0;
            container.addChild(roleHeadView);
            container.alpha = 0;
            TweenLite.to(container,1,{
               "alpha":1,
               "ease":Expo.easeOut
            });
         }
         else if(_loc2_.show == false && moduleName == _loc2_.moduleName)
         {
            if(container)
            {
               removeHead();
            }
            index = 0;
            _userVo = UserModelManager.getIns().playerUserVo1;
         }
         if(_loc2_.hasOwnProperty("selectIndex"))
         {
            roleHeadView.selectIndex = _loc2_.selectIndex;
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         index = int(param1.data);
         if(index == 0)
         {
            _userVo = UserModelManager.getIns().playerUserVo1;
         }
         else
         {
            _userVo = UserModelManager.getIns().playerUserVo2;
         }
         facade.sendNotification("UPDATE_ROLE_HEAD",_userVo);
      }
      
      protected function removeHead() : void
      {
         if(roleHeadView)
         {
            roleHeadView.newRemoveEventListener("change",onChange);
            roleHeadView.removeFromParent(true);
            roleHeadView = null;
         }
      }
   }
}

