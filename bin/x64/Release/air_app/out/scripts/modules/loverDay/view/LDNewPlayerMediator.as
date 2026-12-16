package modules.loverDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.loverDay.model.LoverDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LDNewPlayerMediator extends EventMediator
   {
      
      private var viewer:LDNewPlayerView = new LDNewPlayerView();
      
      private var proxy:LoverDayProxy;
      
      public function LDNewPlayerMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("LoverDayProxy") as LoverDayProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.commit(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NEWPLAYER","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_NEWPLAYER":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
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

