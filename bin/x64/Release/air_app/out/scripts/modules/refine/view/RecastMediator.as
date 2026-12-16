package modules.refine.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RecastMediator extends AbcRefineMediator
   {
      
      private var nTime:Number = 0;
      
      private var nData:Object;
      
      public function RecastMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new RecastView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onClick);
         viewer.newAddEventListener("event-up",onClick);
         viewer.newAddEventListener("cancel",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            nData = param1.data;
            this.startRecast();
         }
         else if(param1.type == "event-up")
         {
            proxy.recastSkill(param1.data);
         }
         else if(param1.type == "cancel")
         {
            clearTimeout(nTime);
         }
      }
      
      protected function startRecast() : void
      {
         proxy.recast(nData);
         nTime = setTimeout(startRecast,500);
         viewer.addCover(1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_RECAST_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_RECAST_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("change",onClick);
         viewer.newRemoveEventListener("event-click",onClick);
         super.onRemove();
      }
   }
}

