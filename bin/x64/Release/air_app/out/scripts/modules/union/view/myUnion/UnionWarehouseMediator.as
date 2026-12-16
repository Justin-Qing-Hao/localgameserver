package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionWarehouseMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionWarehouseView = new UnionWarehouseView();
      
      public function UnionWarehouseMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnSet")
         {
            viewer.openSetBuy();
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.type == "event-click")
         {
            _loc2_ = param1.data;
            if(_loc2_.type == "whBuy")
            {
               if(_loc2_.buyType == 0)
               {
                  proxy.whBuy(_loc2_);
               }
               else
               {
                  proxy.whBuyByUnionMoney(_loc2_);
               }
            }
            else if(_loc2_.type == "whSell")
            {
               proxy.whSell(_loc2_);
            }
            else if(_loc2_.type == "whSetBuy")
            {
               proxy.setBuyNumber(_loc2_);
            }
         }
         else if(param1.data == 0)
         {
            requestData();
         }
         else
         {
            proxy.getWhLog({});
         }
      }
      
      private function requestData() : void
      {
         proxy.getWhGet({"leagueId":UnionManager.getIns().myUnionId});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WAREHOUSE_MEDIATOR","UPDATE_WAREHOUSE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WAREHOUSE_MEDIATOR":
               container.addChild(viewer);
               requestData();
               break;
            case "UPDATE_WAREHOUSE":
               viewer.update();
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

