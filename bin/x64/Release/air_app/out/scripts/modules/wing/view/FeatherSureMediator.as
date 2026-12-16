package modules.wing.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.wing.model.WingProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FeatherSureMediator extends EventMediator
   {
      
      private var viewer:FeatherSureView = new FeatherSureView();
      
      private var proxy:WingProxy;
      
      public function FeatherSureMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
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
         proxy.featherSure(_loc2_);
         facade.sendNotification("UPDATE_FEATHER",_loc3_);
         facade.sendNotification("UPDATE_DISCARD");
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_SURE","UPDATE_SURE_OLD_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WING_SURE":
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

