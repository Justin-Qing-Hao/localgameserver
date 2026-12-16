package modules.activity.view
{
   import flash.display.Sprite;
   import models.vo.module.ActivityVo;
   import modules.EventMediator;
   import modules.oldRecordReturn.model.OldRecordReturnProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AYaoQingYouLiMediator extends EventMediator
   {
      
      private var viewer:AYaoQingYouLiView = new AYaoQingYouLiView();
      
      private var proxy:OldRecordReturnProxy;
      
      public function AYaoQingYouLiMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new OldRecordReturnProxy();
         viewer.newAddEventListener("remove",onClick);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.getInviteReward(param1.data);
         }
         else
         {
            proxy.removeOldPlayer(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_copy")
         {
            Unify.copyString(viewer.code);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ALL_OLD","REMOVE_OLD_PLAYER","OPEN_ACT_CONTENT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityVo = null;
         switch(param1.getName())
         {
            case "UPDATE_ALL_OLD":
               if(viewer.parent)
               {
                  viewer.updateData(param1.getBody());
               }
               break;
            case "REMOVE_OLD_PLAYER":
               viewer.removeOldPlayer(param1.getBody());
               break;
            case "OPEN_ACT_CONTENT_MEDIATOR":
               _loc2_ = param1.getBody() as ActivityVo;
               viewer.removeFromParent();
               if(_loc2_.id == 355)
               {
                  container.addChild(viewer);
                  proxy.requestAll({});
               }
         }
      }
      
      override public function onRemove() : void
      {
         if(proxy)
         {
            facade.removeProxy("OldRecordReturnProxy");
            proxy = null;
         }
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

