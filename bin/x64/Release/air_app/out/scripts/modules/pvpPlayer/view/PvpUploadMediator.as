package modules.pvpPlayer.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvpPlayer.model.PvpPlayerProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PvpUploadMediator extends EventMediator
   {
      
      private var viewer:PvpUploadView = new PvpUploadView();
      
      private var proxy:PvpPlayerProxy;
      
      public function PvpUploadMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PvpPlayerProxy") as PvpPlayerProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_UPLOAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PVP_UPLOAD" === _loc2_)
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

