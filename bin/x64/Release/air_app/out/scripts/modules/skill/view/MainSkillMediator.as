package modules.skill.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MainSkillMediator extends EventMediator
   {
      
      private var viewer:MainSkillView = new MainSkillView();
      
      public function MainSkillMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SKILL_UPGRADE_MEDIATOR",param1.data);
         facade.sendNotification(Const.NEXT_GUIDE);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_MAIN_SKILL_MEDIATOR","CLOSE_VIEW","UPDATE_ROLE_HEAD","UPDATE_CHANGE_JOB","RESET_DATA","UPDATE_SECRET_SKILL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MAIN_SKILL_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.addDataItem();
               break;
            case "UPDATE_ITEM":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_CHANGE_JOB":
               viewer.updateItem();
               break;
            case "RESET_DATA":
               viewer.updateItem();
               break;
            case "UPDATE_SECRET_SKILL":
               viewer.updateSecretSkill();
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

