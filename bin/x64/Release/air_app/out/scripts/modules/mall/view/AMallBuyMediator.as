package modules.mall.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.mall.model.MallProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AMallBuyMediator extends EventMediator
   {
      
      private var viewer:AMallBuyView = new AMallBuyView();
      
      private var proxy:MallProxy;
      
      public function AMallBuyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("MallProxy") as MallProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == 2)
         {
            proxy.buyFashion(param1.data);
         }
         else
         {
            proxy.buy(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TAB","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         if(param1.getName() == "UPDATE_TAB")
         {
            var body:Object = param1.getBody();
            if(body != null && body.hasOwnProperty("name"))
            {
               var marker:Array = [];
               marker["_localQuery"] = body.name == null ? "" : String(body.name);
               marker["_localResetCategory"] = int(body.type) == 1;
               viewer.setData(marker,"__local_search__");
            }
            else
            {
               openMall(String(body));
            }
         }
         else if(param1.getName() == "UPDATE_MONEY")
         {
            viewer.updateItem();
         }
      }
      
      private function openMall(param1:String) : void
      {
         var _loc2_:Array = proxy.getMallData(param1);
         viewer.setData(_loc2_,param1);
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

