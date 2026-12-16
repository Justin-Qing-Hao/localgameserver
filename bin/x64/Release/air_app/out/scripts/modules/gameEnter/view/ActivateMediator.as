package modules.gameEnter.view
{
   import flash.display.Sprite;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import models.GameData;
   import models.vo.RequestVO;
   import modules.EventMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivateMediator extends EventMediator
   {
      
      private var viewer:ActivateView = new ActivateView();
      
      private var bagType:int;
      
      public function ActivateMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RequestVO = null;
         switch(param1)
         {
            case "btn_sure_activate":
               if(viewer.cdkey.length < 15)
               {
                  CreateComponent.createAutoWarnBar("",3,22);
                  return;
               }
               _loc2_ = {"cdkey":viewer.cdkey};
               _loc3_ = new RequestVO("connector.roleHandler.activeUser",_loc2_,backFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
               break;
            case "btn_close_activate":
               viewer.removeFromParent();
               break;
            case "btn_get_activate":
               navigateToURL(new URLRequest("http://my.4399.com/forums/thread-57109816"),"_blank");
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         GameData.isActivate = 1;
         facade.sendNotification("OPEN_RECORD_MEDIATOR");
         viewer.removeFromParent();
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.sendNotification("cmdLoginInServer",param1.user);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVATE_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ACTIVATE_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

