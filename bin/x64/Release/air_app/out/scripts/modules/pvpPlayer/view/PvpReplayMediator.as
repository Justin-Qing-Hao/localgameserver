package modules.pvpPlayer.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvpPlayer.model.PvpPlayerProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PvpReplayMediator extends EventMediator
   {
      
      private var viewer:PvpReplayView = new PvpReplayView();
      
      private var proxy:PvpPlayerProxy;
      
      public function PvpReplayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PvpPlayerProxy") as PvpPlayerProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         facade.sendNotification("CLOSE_MODULE");
         if(param1 == "btn_play")
         {
            facade.sendNotification("CMD_PLAY_PVP_VIDEO",viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_REPLAY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PVP_REPLAY" === _loc2_)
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

