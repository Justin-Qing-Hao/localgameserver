package modules.weaponSpirit.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.weaponSpirit.model.WSpiritProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WSpiritUpgradeMediator extends EventMediator
   {
      
      private var viewer:WSpiritUpgradeView = new WSpiritUpgradeView();
      
      private var proxy:WSpiritProxy;
      
      public function WSpiritUpgradeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WSpiritProxy") as WSpiritProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeFromParent();
               break;
            case "btnUpgrade":
               proxy.upgrade(viewer.param);
               removeFromParent();
         }
      }
      
      protected function removeFromParent() : void
      {
         ClickRoleHead.setRoleHeadShow(true);
         facade.sendNotification("UPDATE_WS");
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WS_UPGRADE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_WS_UPGRADE" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
            ClickRoleHead.setRoleHeadShow(false);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

