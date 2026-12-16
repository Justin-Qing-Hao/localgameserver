package modules.backpack.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.backpack.model.BackpackProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RenewMediator extends EventMediator
   {
      
      private var viewer:RenewView = new RenewView();
      
      private var container:Sprite;
      
      private var proxy:BackpackProxy;
      
      public function RenewMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("BackpackProxy") as BackpackProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnSure")
         {
            proxy.renew(viewer.param);
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RENEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_RENEW" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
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

