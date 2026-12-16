package modules.skill.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SpecialSkillMediator extends EventMediator
   {
      
      private var viewer:SpecialSkillView = new SpecialSkillView();
      
      public function SpecialSkillMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_SPECIAL_SKILL_MEDIATOR","UPDATE_ROLE_HEAD","UPDATE_CHANGE_JOB","RESET_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SPECIAL_SKILL_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.addDataItem();
               break;
            case "UPDATE_CHANGE_JOB":
               viewer.updateItem();
               break;
            case "RESET_DATA":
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

