package modules.formations.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.formations.model.ForProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ForYanSureWashMediator extends EventMediator
   {
      
      private var viewer:ForYanSureWashView = new ForYanSureWashView();
      
      private var proxy:ForProxy;
      
      public function ForYanSureWashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DTZFProxy") as ForProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = {
            "entityId":viewer.entityId,
            "replace":true
         };
         if(param1 == "btn_old")
         {
            _loc2_.replace = false;
            _loc3_ = viewer.oldData;
         }
         else
         {
            _loc3_ = viewer.newData;
         }
         viewer.updateOldData(_loc3_);
         proxy.washSure(_loc2_);
         facade.sendNotification("CMD_UPDATE_FLAG",_loc3_);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WASH_YAN_SURE","UPDATE_SURE_OLD_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WASH_YAN_SURE":
               container.addChild(viewer);
               viewer.update(param1.getBody());
               break;
            case "UPDATE_SURE_OLD_DATA":
               if(param1.getBody())
               {
                  viewer.updateOldData(param1.getBody());
               }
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

