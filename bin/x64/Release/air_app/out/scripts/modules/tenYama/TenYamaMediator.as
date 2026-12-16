package modules.tenYama
{
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TenYamaMediator extends BasicMediator
   {
      
      private var viewer:TenYamaModule;
      
      public function TenYamaMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TenYamaModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data.type == 1)
         {
            if(param1.data.num > 0)
            {
               removeMySelf();
            }
            else
            {
               facade.sendNotification("CMD_AGAIN_FIGHT",param1.data.id);
            }
         }
         else if(param1.data.type == "sweep")
         {
            facade.sendNotification("CMD_CREATE_MODULE",param1.data,"sweep");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SWEEP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_SWEEP" === _loc2_)
         {
            if(viewer.parent)
            {
               viewer.update();
            }
         }
      }
      
      override public function onRemove() : void
      {
      }
   }
}

