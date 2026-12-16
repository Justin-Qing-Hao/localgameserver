package modules.union.view.myUnion
{
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import modules.union.view.utils.UnionApplyLimitView;
   import modules.union.view.utils.UnionTraineeSetView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionApplyMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionApplyView = new UnionApplyView();
      
      private var applyLimitView:UnionApplyLimitView;
      
      private var traineeSetView:UnionTraineeSetView;
      
      public function UnionApplyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         applyLimitView = new UnionApplyLimitView(param3);
         applyLimitView.newAddEventListener("change",onSendMessage2);
         traineeSetView = new UnionTraineeSetView(param3);
         traineeSetView.newAddEventListener("change",onSendMessage3);
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         proxy.setLimit(param1.data);
         param1.currentTarget.removeFromParent();
      }
      
      private function onSendMessage3(param1:MoonEvent) : void
      {
         proxy.setTrainess(param1.data);
         param1.currentTarget.removeFromParent();
      }
      
      private function requestData() : void
      {
         proxy.applyList({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_allReject")
         {
            proxy.removeAllApply({});
         }
         else if(param1 == "btn_setApply")
         {
            container.addChild(applyLimitView);
         }
         else if(param1 == "btn_blacklist")
         {
            facade.sendNotification("OPEN_BLACKLIST_MEDIATOR");
         }
         else if(param1 == "btn_traineeSet")
         {
            container.addChild(traineeSetView);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.applyToDo(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_APPLY_MEDIATOR","CLOSE_VIEW","GET_APPLY_LIST","UPDATE_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_UNION_APPLY_MEDIATOR":
               container.addChild(viewer);
               requestData();
               break;
            case "GET_APPLY_LIST":
            case "UPDATE_LIST":
               if(viewer.parent)
               {
                  viewer.setData();
               }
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

