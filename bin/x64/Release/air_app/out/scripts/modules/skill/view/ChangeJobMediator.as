package modules.skill.view
{
   import com.wdcgame.engine.model.RoleConfigVO;
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.skill.model.SkillChangeProxy;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChangeJobMediator extends EventMediator
   {
      
      private var viewer:ChangeJobView = new ChangeJobView();
      
      private var bagType:int;
      
      private var proxy:SkillChangeProxy;
      
      public function ChangeJobMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SkillChangeProxy") as SkillChangeProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_mpt")
         {
            proxy.removeJob({"id":viewer.resetId});
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var targetId:int;
         var vo:RoleConfigVO;
         var tip:String;
         var e:MoonEvent = param1;
         if(GameData.playerPos != "battle")
         {
            targetId = int(e.data);
            vo = ItemVoManager.getIns().getRoleVo(targetId);
            tip = ItemVoManager.getIns().getTipsContentById(180) + vo.name + "？";
            CreateComponent.createWarnBar(tip).backFunction = (function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  proxy.changeJob({
                     "targetId":e.data,
                     "index":ClickRoleHead.index
                  });
               };
            })();
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,181);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_CHANGE_JOB","OPEN_CHANGE_JOB_MEDIATOR","RESET_DATA","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_CHANGE_JOB":
               viewer.updateChangeJob();
               break;
            case "OPEN_CHANGE_JOB_MEDIATOR":
               viewer.update();
               if(viewer.getMainPanel())
               {
                  viewer.setRole();
               }
               container.addChild(viewer);
               break;
            case "RESET_DATA":
               if(viewer.parent)
               {
                  viewer.reset();
               }
               break;
            case "UPDATE_ROLE_HEAD":
               if(viewer.parent)
               {
                  viewer.setRole();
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

