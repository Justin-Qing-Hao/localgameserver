package modules.catchFishMonster.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.catchFishMonster.model.CFMProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CFMGameMediator extends EventMediator
   {
      
      private var viewer:CFMGameView = new CFMGameView();
      
      private var proxy:CFMProxy;
      
      public function CFMGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CFMProxy") as CFMProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CFM_GAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_CFM_GAME" === _loc2_)
         {
            container.addChild(viewer);
            viewer.start();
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

