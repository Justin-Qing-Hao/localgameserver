package modules.petElfLottery.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petElfLottery.model.PELProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PELSelectMediator extends EventMediator
   {
      
      private var viewer:PELSelectView = new PELSelectView();
      
      private var proxy:PELProxy;
      
      public function PELSelectMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PELProxy") as PELProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_PEL_LOTTERY",param1.data);
         viewer.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 === "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PEL_SELECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PEL_SELECT" === _loc2_)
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

