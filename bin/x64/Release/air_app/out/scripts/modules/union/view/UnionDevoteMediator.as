package modules.union.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionDevoteMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionDevoteView = new UnionDevoteView();
      
      public function UnionDevoteMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.devote(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_redevote":
               if(UnionManager.getIns().unionLevel >= CommonConfig.reDevotenUnionLevel)
               {
                  facade.sendNotification("OPEN_UNION_REDEVOTE_MEDIATOR");
                  viewer.removeFromParent();
               }
               else
               {
                  viewer.alert(259,"联盟等级需要达到" + CommonConfig.reDevotenUnionLevel + "级才可以补贡");
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_DEVOTE_MEDIATOR","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UNION_DEVOTE_MEDIATOR":
               container.addChild(viewer);
               viewer.updateRed();
               break;
            case "UPDATE_MONEY":
               viewer.updateMoney();
               viewer.updateItem();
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

