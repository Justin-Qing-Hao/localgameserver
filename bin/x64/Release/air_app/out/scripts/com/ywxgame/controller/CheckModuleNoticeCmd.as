package com.ywxgame.controller
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import modules.moduleNotice.ModuleNoticeMediator;
   import modules.moduleNotice.ModuleNoticeModule;
   import modules.moduleNotice.model.MNProxy;
   import modules.moduleNotice.utils.MNConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CheckModuleNoticeCmd extends ModuleCommand
   {
      
      private var assetName:String;
      
      public function CheckModuleNoticeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CHECK_MODULE_NOTICE";
         assetName = "moduleNotice";
         if(MNProxy.isOpen)
         {
            if(facade.hasMediator(assetName) == false)
            {
               AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName(assetName),"swf",createModuleNotice);
            }
            else
            {
               facade.sendNotification(MNConst.UPDATE_MAIN);
            }
         }
         else
         {
            facade.sendNotification(MNConst.CLOSE_MAIN);
         }
      }
      
      private function createModuleNotice(... rest) : void
      {
         var _loc2_:ModuleNoticeModule = new ModuleNoticeModule();
         var _loc4_:ModuleNoticeMediator = new ModuleNoticeMediator(assetName,_loc2_);
         facade.registerMediator(_loc4_);
         var _loc3_:Sprite = facade.retrieveMediator("toolScene").getViewComponent() as Sprite;
         _loc3_.addChild(_loc2_);
      }
   }
}

