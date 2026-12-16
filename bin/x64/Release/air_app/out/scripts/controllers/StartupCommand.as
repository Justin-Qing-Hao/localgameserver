package controllers
{
   import models.constants.Const;
   import models.proxys.ModuleInitDataProxy;
   import models.proxys.PreloadProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartupCommand extends SimpleCommand
   {
      
      public function StartupCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerProxy(new PreloadProxy());
         facade.registerProxy(new ModuleInitDataProxy());
         facade.registerCommand(Const.CMD_LOAD_BUNDLE_ASSETS_COMPLETE,LoadBundleAssetCompleteCmd);
         facade.registerCommand("loadBundleAssets",LoadBundleAssetCmd);
         facade.registerCommand("cmdInitGame",InitGameCmd);
      }
   }
}

