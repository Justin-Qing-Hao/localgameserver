package modules.superWarehouse
{
   import modules.BasicMediator;
   import modules.warehouse.model.WarehouseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SuperWarehouseMediator extends BasicMediator
   {
      
      private var viewer:SuperWarehouseModule;
      
      private var proxy:WarehouseProxy;
      
      public function SuperWarehouseMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SuperWarehouseModule;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("BAG_EXTEND",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            if(param1.dataType == 0)
            {
               proxy.bagToWarehouseSuper(param1.data);
            }
            else
            {
               proxy.warehouseToBagSuper(param1.data);
            }
         }
         else
         {
            proxy.bagExtend(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WarehouseProxy();
         facade.registerProxy(proxy);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.updateItem();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WarehouseProxy");
         super.onRemove();
      }
   }
}

