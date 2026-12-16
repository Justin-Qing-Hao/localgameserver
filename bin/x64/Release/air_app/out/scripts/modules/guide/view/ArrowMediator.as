package modules.guide.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArrowMediator extends EventMediator
   {
      
      private var viewer:ArrowView = new ArrowView();
      
      public function ArrowMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("complete",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_GUIDE");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARROW_MEDIATOR",Const.MODULE_COMPLETE_ADD,Const.MODULE_START_ADD,Const.MODULE_START_REMOVE,Const.NEXT_GUIDE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_ARROW_MEDIATOR":
               container.addChild(viewer);
               break;
            case Const.MODULE_START_ADD:
               if(checkName(String(param1.getBody())))
               {
                  viewer.visible = false;
               }
               break;
            case Const.MODULE_COMPLETE_ADD:
               if(checkName(String(param1.getBody())))
               {
                  viewer.visible = true;
               }
               break;
            case Const.MODULE_START_REMOVE:
               if(checkName(String(param1.getBody())))
               {
                  viewer.nextFrame();
               }
               break;
            case Const.NEXT_GUIDE:
               viewer.nextFrame();
         }
      }
      
      private function checkName(param1:String) : Boolean
      {
         if(param1 == "task")
         {
            return true;
         }
         if(param1 == "skill")
         {
            return true;
         }
         if(param1 == "heartMedical")
         {
            return true;
         }
         return false;
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

