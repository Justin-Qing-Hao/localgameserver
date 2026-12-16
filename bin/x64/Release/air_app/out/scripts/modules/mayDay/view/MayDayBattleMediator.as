package modules.mayDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.mayDay.model.MayDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MayDayBattleMediator extends EventMediator
   {
      
      private var viewer:MayDayBattleView = new MayDayBattleView();
      
      private var proxy:MayDayProxy;
      
      public function MayDayBattleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MayDayProxy") as MayDayProxy;
         viewer.newAddEventListener("complete",onSend);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_MODULE");
         proxy.endKill({"score":param1.data});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BATTLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_BATTLE" === _loc2_)
         {
            container.stage.addChild(viewer);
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

