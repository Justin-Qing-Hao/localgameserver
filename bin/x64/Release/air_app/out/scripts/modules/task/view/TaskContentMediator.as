package modules.task.view
{
   import localfix.LocalDailyUI;
   import flash.display.Sprite;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.TownParam;
   import models.vo.module.TaskVo;
   import modules.EventMediator;
   import modules.task.model.TaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskContentMediator extends EventMediator
   {
      
      private var viewer:TaskContentView = new TaskContentView();
      
      private var bagType:int;
      
      public function TaskContentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:TaskProxy = facade.retrieveProxy("TaskProxy") as TaskProxy;
         if(param1 == "btn_zdqw")
         {
            _loc2_.goToCreateTeam(viewer.taskData.dungeonId);
         }
         else
         {
            _loc2_.giveup({"qId":viewer.taskData.id});
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:TownParam = null;
         var _loc5_:Object = param1.data;
         var _loc2_:TaskVo = viewer.taskData;
         var _loc4_:TaskProxy = facade.retrieveProxy("TaskProxy") as TaskProxy;
         if(_loc5_.type == 0)
         {
            _loc4_.accept({"qId":_loc2_.id});
         }
         else if(_loc5_.type == 1)
         {
            if(_loc2_.openModule === "town")
            {
               _loc3_ = UserModelManager.getIns().getLastEnterTown();
               if(!_loc3_.IsTownCity())
               {
                  CommandModelManager.goToTown(5);
                  facade.sendNotification("cmdEnterScene",{"sceneId":5});
               }
               facade.sendNotification("CLOSE_MODULE");
               return;
            }
            if([100011,100021,100031,100041,100051,100061,100071,100081,100091].indexOf(int(_loc2_.dungeonId)) >= 0 && LocalDailyUI.interceptModule("nineTower"))
            {
               facade.sendNotification("CLOSE_MODULE");
               return;
            }
            if(_loc2_.dungeonId > 0)
            {
               if(_loc2_.openModule == "createTeam")
               {
                  facade.sendNotification("CLOSE_MODULE");
                  facade.sendNotification("CMD_CREATE_MODULE",1,"createTeam");
                  return;
               }
               facade.sendNotification(Const.CMD_GO_FIGHT,_loc2_.dungeonId);
            }
            else
            {
               facade.sendNotification("CLOSE_MODULE");
               if(_loc2_.openModule != "nineTower" || !LocalDailyUI.interceptModule("nineTower"))
               {
                  facade.sendNotification("CMD_CREATE_MODULE",null,_loc2_.openModule);
               }
            }
         }
         else
         {
            _loc4_.commit({"qId":_loc2_.id});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","TASK_UPDATE_LIST","TASK_UPDATE_CONTENT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               viewer.updateItem();
               break;
            case "TASK_UPDATE_LIST":
               viewer.clear();
               break;
            case "TASK_UPDATE_CONTENT":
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

