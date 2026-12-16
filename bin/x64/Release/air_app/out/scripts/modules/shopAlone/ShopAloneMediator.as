package modules.shopAlone
{
   import modules.BasicMediator;
   import modules.shop.model.ShopProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopAloneMediator extends BasicMediator
   {
      
      private var viewer:ShopAloneModule;
      
      public function ShopAloneMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ShopAloneModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:ShopProxy = null;
         if(param1.dataType == "btn_close")
         {
            this.removeMySelf();
         }
         else if(param1.dataType == "btnBuy")
         {
            _loc2_ = new ShopProxy();
            _loc2_.buy(param1.data);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SHOP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_MODULE":
            case "UPDATE_SHOP":
               break;
            default:
               return;
         }
         removeMySelf();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
   }
}

