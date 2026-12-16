package modules.jieQiActivity
{
   import modules.BasicMediator;
   import modules.activity.model.ActivityProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JieQiActivityMediator extends BasicMediator
   {
      
      private var viewer:JieQiActivityModule;
      
      private var proxy:ActivityProxy;
      
      public function JieQiActivityMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as JieQiActivityModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("add",onBuy);
         viewer.newAddEventListener("remove",onClose);
         proxy = new ActivityProxy();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getRewardReset({"activeId":param1.data});
      }
      
      private function onBuy(param1:MoonEvent) : void
      {
         proxy.buyShop({
            "shopId":param1.data,
            "count":1
         });
      }
      
      private function onClose(param1:MoonEvent) : void
      {
         removeMySelf();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_MONEY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               break;
            default:
               return;
         }
         viewer.update();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

