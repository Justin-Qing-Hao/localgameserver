package modules.magicWeapon.view.wash
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RuneSureWashMediator extends EventMediator
   {
      
      private var viewer:RuneSureWashView = new RuneSureWashView();
      
      private var proxy:MagicWeaponProxy;
      
      public function RuneSureWashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         if(param1 == "btn_old")
         {
            _loc2_ = viewer.oldData;
         }
         else
         {
            _loc2_ = viewer.newData;
            proxy.washRuneSure({});
         }
         viewer.updateOldData(_loc2_);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WASH_SURE","UPDATE_SURE_OLD_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WASH_SURE":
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

