package modules.activity.view
{
   import flash.display.Sprite;
   import models.vo.module.ActivityVo;
   import modules.EventMediator;
   import modules.activity.model.ActivityProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityContentMediator extends EventMediator
   {
      
      private var viewer:ActivityContentView = new ActivityContentView();
      
      private var bagType:int;
      
      public function ActivityContentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         setInputView();
      }
      
      private function setInputView() : void
      {
         viewer.setInput(ActivityInputMediator(facade.retrieveMediator("ACT_INPUT_MEDIATOR")).view);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:ActivityProxy = facade.retrieveProxy("ActivityProxy") as ActivityProxy;
         switch(param1.dataType)
         {
            case 1:
               _loc4_.getReward(param1.data);
               break;
            case 2:
               _loc4_.openChild(param1.data);
               break;
            case 3:
               facade.sendNotification("CLOSE_MODULE");
               _loc2_ = param1.data.param;
               _loc3_ = param1.data.moduleName;
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,_loc3_);
               break;
            case 4:
               _loc4_.getRewardReset(param1.data);
               break;
            case 5:
               _loc4_.getArgotReward(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_ACT_CONTENT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityVo = null;
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               viewer.updateItem();
               break;
            case "OPEN_ACT_CONTENT_MEDIATOR":
               _loc2_ = param1.getBody() as ActivityVo;
               if(_loc2_.iconUrl == "intoModule")
               {
                  trace(_loc2_.iconUrl);
                  return;
               }
               viewer.setData(param1.getBody());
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

