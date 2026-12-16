package modules.minYearTogether.view
{
   import com.ywxgame.models.manager.EveryDayActivity;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.EventMediator;
   import modules.minYearTogether.model.MYTProxy;
   import modules.task.model.TaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MYTGiftMediator extends EventMediator
   {
      
      private var viewer:MYTGiftView = new MYTGiftView();
      
      private var proxy:MYTProxy;
      
      public function MYTGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MYTProxy") as MYTProxy;
         viewer.newAddEventListener("getSignReward",getSignReward);
         viewer.newAddEventListener("getTaskReward",getTaskReward);
      }
      
      private function getSignReward(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         var _loc3_:String = null;
         if(_loc2_.isPay)
         {
            _loc3_ = viewer.leftTip;
         }
         proxy.checkAgainSendMessage("scene.activityHandler.getYearReward",getSignRewardBack,_loc2_,_loc3_);
      }
      
      private function getSignRewardBack(param1:Object) : void
      {
         proxy.updateSaveData(param1);
         EveryDayActivity.getIns().initData(param1);
         viewer.updateLeft();
         facade.sendNotification("UPDATE_RED");
      }
      
      private function getTaskReward(param1:MoonEvent) : void
      {
         var _loc2_:TaskProxy = new TaskProxy();
         _loc2_.commit({"qId":CommonConfig.yearMinTaskId});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MYT_GIFT","CLOSE_VIEW","UPDATE_ITEM","UPDATE_TASK_NAVIGATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MYT_GIFT":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
            case "UPDATE_TASK_NAVIGATE":
               if(viewer.parent)
               {
                  viewer.updateRight();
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

