package com.wdcgame.frame.controls
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WGoInGameCmd extends SimpleCommand
   {
      
      private var us:Array;
      
      private var inter:uint;
      
      public function WGoInGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:ResourceVO = null;
         var _loc9_:int = 0;
         var _loc8_:RoleConfigVO = null;
         var _loc3_:Array = null;
         var _loc2_:AssetItem = null;
         super.execute(param1);
         var _loc7_:LevelConfigVO = GameFrame.battleModelManager.levelInfo.Config;
         var _loc5_:Array = _loc7_.monsterID;
         us = [];
         var _loc4_:ResBundle = new ResBundle(onc1,null,null);
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc8_ = ManModelManager.getIns().getManById(_loc5_[_loc9_]);
            _loc6_ = ResourceProxy.getConfigById(_loc8_.resourceId);
            us.push(_loc6_);
            _loc4_.AddByteToLoad(_loc6_.getManNormalURL(),null,"bytes");
            _loc9_++;
         }
         if(_loc7_.resourceId > 0)
         {
            _loc6_ = ResourceProxy.getConfigById(_loc7_.resourceId);
            _loc3_ = _loc6_.battle.split(";");
            _loc2_ = AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl(_loc3_[0]));
            if(_loc2_)
            {
               _loc2_.destory();
            }
            _loc2_ = AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl(_loc3_[1]));
            if(_loc2_)
            {
               _loc2_.destory();
            }
            _loc4_.AddByteToLoad(AssetsURL.getAssetsUrl(_loc3_[0]),null,"bytes");
            _loc4_.AddByteToLoad(AssetsURL.getAssetsUrl(_loc3_[1]),null,"swf");
         }
         _loc4_.start();
      }
      
      private function onc1(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc3_:AssetItem = null;
         _loc4_ = 0;
         while(_loc4_ < us.length)
         {
            _loc2_ = us[_loc4_];
            _loc3_ = AssetManager.getIns().getAsset(_loc2_.getManNormalURL());
            if(_loc2_.resourceType == 31)
            {
               ManResourceManager.getIns().BuildDragonManResourceVOByLoad(_loc2_.getManNormalURL(),_loc3_.data,null);
            }
            else if(_loc2_.resourceType == 11)
            {
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.getManNormalURL(),_loc3_.data,11,null);
            }
            _loc4_++;
         }
         inter = setInterval(check,100);
      }
      
      private function check() : void
      {
         if(ManResourceManager.getIns().isAllReady)
         {
            clearInterval(inter);
            facade.sendNotification("nfLevelResourceLoadComplete");
         }
      }
   }
}

