package modules.gameEnter.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectP1P2Mediator extends EventMediator
   {
      
      private var viewer:SelectP1P2View = new SelectP1P2View();
      
      private var saveNum:int;
      
      public function SelectP1P2Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_cancel":
               break;
            case "btn_singleton":
               facade.sendNotification("CMD_CREATE_MODULE",{
                  "type":1,
                  "saveNum":saveNum
               },"createRole");
               facade.sendNotification("RECORD_CLOSE");
               break;
            case "btn_double":
               facade.sendNotification("CMD_CREATE_MODULE",{
                  "type":2,
                  "saveNum":saveNum
               },"createRole");
               facade.sendNotification("RECORD_CLOSE");
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SELECTP1P2_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("SELECTP1P2_MEDIATOR" === _loc2_)
         {
            saveNum = int(param1.getBody());
            facade.sendNotification("CMD_CREATE_MODULE",{
               "type":1,
               "saveNum":saveNum
            },"createRole");
            facade.sendNotification("RECORD_CLOSE");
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

