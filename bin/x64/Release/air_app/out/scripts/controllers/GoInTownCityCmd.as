package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.utils.ByteArray;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GoInTownCityCmd extends SimpleCommand
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      private var _mans:Array;
      
      private var _lastTime:Number;
      
      private var levo:LevelConfigVO;
      
      private var szurl:Array;
      
      private var _newarr:Array;
      
      private var bp:BattleLevelParam;
      
      private var _npcmans:Array = [];
      
      public function GoInTownCityCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         bp = param1.getBody() as BattleLevelParam;
         if(!bp)
         {
            return;
         }
         var _loc4_:LevelConfigVO = bp.Config;
         var _loc3_:String = ".tmx";
         var _loc6_:String = AssetsURL.getMapURL(_loc4_.mapURL + _loc3_);
         var _loc5_:String = AssetsURL.getMapURL(_loc4_.mapURL + ".swf");
         var _loc10_:ResBundle = new ResBundle(onLoadC,onLoadProgress,onIoError);
         _loc10_.Add(_loc6_,"bytes");
         _loc10_.Add(_loc5_,"swf");
         _loc5_ = ResourceManager.getIns().getAssetURLByName("mission");
         _loc10_.Add(_loc5_,"swf");
         _loc5_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _loc10_.Add(_loc5_,"bytes");
         szurl = [];
         _mans = [];
         var _loc2_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.users.length)
         {
            _mans.push(_loc2_.users[_loc8_].charId);
            _loc8_++;
         }
         if(_loc2_.Config.id == 2201)
         {
            _loc9_ = 0;
            while(_loc9_ < UserModelManager.Union_World_BossIds.length)
            {
               if(_mans.indexOf(UserModelManager.Union_World_BossIds[_loc9_]) == -1)
               {
                  _mans.push(UserModelManager.Union_World_BossIds[_loc9_]);
               }
               _loc9_++;
            }
         }
         var _loc7_:Array = getMansURls(_mans);
         _npcmans = [];
         if(_loc4_.monsterID)
         {
            _npcmans = _npcmans.concat(_loc4_.monsterID);
         }
         _loc7_ = _loc7_.concat(getNpcMansUrls(_npcmans));
         _loc11_ = 0;
         while(_loc11_ < _loc7_.length)
         {
            _loc10_.Add(_loc7_[_loc11_],"bytes");
            _loc11_++;
         }
         _loc10_.start();
      }
      
      private function getNpcMansUrls(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = int(param1[_loc6_]);
            _loc3_ = ManModelManager.getIns().getNPCById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManNormalURL());
            _loc6_++;
         }
         return _loc2_;
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = int(param1[_loc6_]);
            _loc3_ = ManModelManager.getIns().getManById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManNormalURL());
            _loc6_++;
         }
         return _loc2_;
      }
      
      private function onLoadProgress(... rest) : void
      {
         facade.sendNotification("nfLoadingAssets",rest[0]);
      }
      
      private function onIoError(param1:String) : void
      {
         facade.sendNotification("NF_LOADING_ASSETS_ERROR","找不到=" + param1);
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc6_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:AssetItem = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:AssetItem = null;
         _loc11_ = 0;
         while(_loc11_ < _mans.length)
         {
            _loc6_ = int(_mans[_loc11_]);
            _loc2_ = ModelManager.getManResVO(_loc6_);
            _loc10_ = 0;
            while(_loc10_ < param1.length)
            {
               _loc4_ = param1[_loc10_];
               if(_loc4_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc4_.url,_loc4_.data,_loc2_.resourceType,null);
               }
               if(_loc4_.url == _loc2_.getManBattleURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc4_.url,_loc4_.data,11,null);
               }
               _loc10_++;
            }
            _loc11_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _npcmans.length)
         {
            _loc6_ = int(_npcmans[_loc7_]);
            _loc2_ = ModelManager.getManResVO(_loc6_);
            _loc8_ = 0;
            while(_loc8_ < param1.length)
            {
               _loc5_ = param1[_loc8_];
               if(_loc5_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc5_.url,_loc5_.data,_loc2_.resourceType,null);
               }
               _loc8_++;
            }
            _loc7_++;
         }
         var _loc9_:String = ResourceManager.getIns().getAssetURLByName("mission2");
         var _loc3_:ByteArray = AssetManager.getIns().getAsset(_loc9_).data;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc9_,_loc3_,11,null);
         facade.sendNotification("CMD_CREATE_TOWN_CITY",bp);
      }
      
      private function onLoadC1() : void
      {
      }
   }
}

