package modules.pvpPlayer
{
   import modules.BasicMediator;
   import modules.pvpPlayer.model.PvpPlayerProxy;
   import modules.pvpPlayer.view.PvpReplayMediator;
   import modules.pvpPlayer.view.PvpUploadMediator;
   
   public class PvpPlayerMediator extends BasicMediator
   {
      
      private var viewer:PvpPlayerModule;
      
      public function PvpPlayerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PvpPlayerModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new PvpPlayerProxy());
         facade.registerMediator(new PvpUploadMediator("PVP_UPLOAD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpReplayMediator("PVP_REPLAY_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData.type == "pvpReplay")
         {
            facade.sendNotification("OPEN_PVP_REPLAY");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PvpPlayerProxy");
         facade.removeMediator("PVP_UPLOAD_MEDIATOR");
         facade.removeMediator("PVP_REPLAY_MEDIATOR");
      }
   }
}

