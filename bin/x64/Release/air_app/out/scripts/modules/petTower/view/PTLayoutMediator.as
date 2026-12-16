package modules.petTower.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petTower.model.PTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PTLayoutMediator extends EventMediator
   {
      
      protected var viewer:PTLayoutView = new PTLayoutView();
      
      protected var proxy:PTProxy;
      
      public function PTLayoutMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PTProxy") as PTProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.isDo)
         {
            viewer.isDo = false;
            proxy.saveTeam({"pets":viewer.param});
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LAYOUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_LAYOUT" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         viewer.removeFromParent(true);
      }
   }
}

