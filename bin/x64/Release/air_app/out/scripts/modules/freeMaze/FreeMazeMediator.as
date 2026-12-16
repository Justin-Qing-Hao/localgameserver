package modules.freeMaze
{
   import localfix.LocalFreeMazeUI;
   import modules.BasicMediator;
   import modules.freeMaze.controller.RenameCmd;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.SkinDataManager;
   import modules.freeMaze.view.FMEditMediator;
   import modules.freeMaze.view.FMGameMediator;
   import modules.freeMaze.view.FMHomeMediator;
   import modules.freeMaze.view.FMRankMediator;
   import modules.freeMaze.view.FMRenameMediator;
   import modules.freeMaze.view.FMShopMediator;
   import modules.freeMaze.view.FMSkinMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FreeMazeMediator extends BasicMediator
   {
      
      private var viewer:FreeMazeModule;
      
      private var proxy:FMProxy;
      
      public function FreeMazeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FreeMazeModule;
      }
      
      override protected function initStartupCommand() : void
      {
         LocalFreeMazeUI.start();
         SkinDataManager.getIns().init();
         proxy = new FMProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new FMHomeMediator("MEDIATOR_HOME",viewComponent,moduleName));
         facade.registerMediator(new FMEditMediator("MEDIATOR_EDIT",viewComponent,moduleName));
         facade.registerMediator(new FMRankMediator("MEDIATOR_RANK",viewComponent,moduleName));
         facade.registerMediator(new FMGameMediator("MEDIATOR_GAME",viewComponent,moduleName));
         facade.registerMediator(new FMShopMediator("MEDIATOR_SHOP",viewComponent,moduleName));
         facade.registerMediator(new FMSkinMediator("MEDIATOR_SKIN",viewComponent,moduleName));
         facade.registerMediator(new FMRenameMediator("MEDIATOR_RENAME",viewComponent,moduleName));
         facade.registerCommand("RENAME_CMD",RenameCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("ALONE_PLAY_GAME_OVER");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("ALONE_PLAY_GAME_OVER" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         proxy.getMyData();
         if(param1.localData && param1.localData.vo)
         {
            facade.sendNotification("ALONE_PLAY_GAME_START",param1.localData.vo);
         }
      }
      
      override public function onRemove() : void
      {
         LocalFreeMazeUI.stop();
         facade.removeProxy("FMProxy");
         facade.removeMediator("MEDIATOR_HOME");
         facade.removeMediator("MEDIATOR_EDIT");
         facade.removeMediator("MEDIATOR_RANK");
         facade.removeMediator("MEDIATOR_GAME");
         facade.removeMediator("MEDIATOR_SHOP");
         facade.removeMediator("MEDIATOR_SKIN");
         facade.removeMediator("MEDIATOR_RENAME");
      }
   }
}

