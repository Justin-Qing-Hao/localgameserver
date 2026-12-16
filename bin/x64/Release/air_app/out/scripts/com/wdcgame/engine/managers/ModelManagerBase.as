package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.UserData;
   import com.wdcgame.engine.model.UserLevelData;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Singleton;
   
   public class ModelManagerBase extends Singleton
   {
      
      private var _userData:UserData;
      
      public function ModelManagerBase()
      {
         super();
      }
      
      public static function getIns() : ModelManagerBase
      {
         return Singleton.getIns(ModelManagerBase);
      }
      
      public function get userData() : UserData
      {
         return _userData;
      }
      
      public function getNew(param1:int = 100, param2:Boolean = false) : UserData
      {
         var _loc4_:int = 0;
         var _loc3_:UserData = new UserData();
         _loc3_.currentStage = 1;
         _loc3_.lasetStage = 1;
         _loc3_.sound = true;
         _loc3_.LevelData = new Vector.<UserLevelData>();
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_.LevelData.push(new UserLevelData(_loc4_ + 1,0,0,false,_loc4_ == 0 ? true : param2));
            _loc4_++;
         }
         _userData = _loc3_;
         return _loc3_;
      }
      
      public function clearCurrentLevelAsset() : void
      {
         var _loc3_:ResourceVO = null;
         var _loc6_:int = 0;
         var _loc5_:RoleConfigVO = null;
         var _loc4_:LevelConfigVO = GameFrame.battleModelManager.levelInfo.Config;
         var _loc2_:Array = _loc4_.monsterID;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_ = ManModelManager.getIns().getManById(_loc2_[_loc6_]);
            _loc3_ = ResourceProxy.getConfigById(_loc5_.resourceId);
            AssetManager.getIns().RemoveAsset(_loc3_.getManNormalURL());
            ManResourceManager.getIns().RemoveResouseByUrl(_loc3_.getManNormalURL());
            _loc6_++;
         }
         _loc3_ = ResourceProxy.getConfigById(_loc4_.resourceId);
         var _loc1_:Array = _loc3_.battle.split(";");
         AssetManager.getIns().RemoveAsset(AssetsURL.getAssetsUrl(_loc1_[0]));
         AssetManager.getIns().RemoveAsset(AssetsURL.getAssetsUrl(_loc1_[1]));
      }
   }
}

