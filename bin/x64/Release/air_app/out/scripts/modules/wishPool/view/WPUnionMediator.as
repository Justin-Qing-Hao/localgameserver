package modules.wishPool.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.wishPool.model.WishPoolProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WPUnionMediator extends EventMediator
   {
      
      private var viewer:WPUnionView = new WPUnionView();
      
      private var proxy:WishPoolProxy;
      
      public function WPUnionMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WishPoolProxy") as WishPoolProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WP_UNION"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_WP_UNION" === _loc2_)
         {
            container.addChild(viewer);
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

