package modules.npcTalk
{
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NpcTalkMediator extends BasicMediator
   {
      
      private var viewer:NpcTalkModule;
      
      public function NpcTalkMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NpcTalkModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_MODULE");
         if(param1.dataType != null)
         {
            facade.sendNotification("CMD_CREATE_MODULE",{"type":param1.dataType},String(param1.data));
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,String(param1.data));
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

