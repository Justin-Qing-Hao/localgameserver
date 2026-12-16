package modules.achieve.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.achieve.model.AchieveProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveShowGetMediator extends EventMediator
   {
      
      private var viewer:AchieveShowGetView = new AchieveShowGetView();
      
      private var proxy:AchieveProxy;
      
      private var isCommitAll:Boolean;
      
      public function AchieveShowGetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("AchieveProxy") as AchieveProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.isShowItem = true;
         proxy.commit({"qId":param1.data});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACHIEVE","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGetReward")
         {
            facade.sendNotification("OPEN_GET_REWARD_MEDIATOR",viewer.labelType);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ACHIEVE":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

