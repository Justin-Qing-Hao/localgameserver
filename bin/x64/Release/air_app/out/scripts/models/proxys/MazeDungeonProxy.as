package models.proxys
{
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.VoBasic;
   import flash.utils.getDefinitionByName;
   import models.managers.ModelManager;
   import models.vo.module.MazeDeployConfigVO;
   import models.vo.module.MazeDungeonConfigVO;
   import models.vo.module.MazeEventConfigVO;
   import models.vo.module.MazeEventTypeConfigVO;
   import models.vo.module.MazeGenerateConfigVO;
   import models.vo.module.MazeGoodsConfigVO;
   import models.vo.module.MazePropConfigVO;
   import models.vo.module.MazeRewardConfigVO;
   import models.vo.module.MazeRoleConfigVO;
   import models.vo.module.MazeShopConfigVO;
   
   public class MazeDungeonProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "MazeDungeonProxy";
      
      MazeDeployConfigVO;
      MazeDungeonConfigVO;
      MazeEventConfigVO;
      MazeEventTypeConfigVO;
      MazeGenerateConfigVO;
      MazeGoodsConfigVO;
      MazePropConfigVO;
      MazeRewardConfigVO;
      MazeShopConfigVO;
      MazeRoleConfigVO;
      
      public function MazeDungeonProxy(param1:Object = null)
      {
         super("MazeDungeonProxy",param1);
      }
      
      public static function parseConfigsByName(param1:String) : Array
      {
         var _loc6_:Object = null;
         var _loc2_:VoBasic = null;
         var _loc5_:MazeDungeonProxy = ApplicationFacade.getInstance().retrieveProxy("MazeDungeonProxy") as MazeDungeonProxy;
         if(ModelManager.getIns().cgVer == 2)
         {
            _loc6_ = _loc5_.getData()[param1];
         }
         else
         {
            _loc6_ = JSON.parse(_loc5_.getData()[param1]);
         }
         var _loc4_:Class = getDefinitionByName("models.vo.module." + param1 + "ConfigVO") as Class;
         var _loc3_:Array = [];
         for(var _loc7_:String in _loc6_)
         {
            _loc2_ = new _loc4_();
            _loc2_.buildFromObject(_loc6_[_loc7_]);
            _loc3_.push(_loc2_);
         }
         return _loc3_;
      }
      
      public static function getJsonDataByRoleId(param1:int) : Object
      {
         var _loc4_:Object = null;
         var _loc3_:MazeDungeonProxy = ApplicationFacade.getInstance().retrieveProxy("MazeDungeonProxy") as MazeDungeonProxy;
         if(ModelManager.getIns().cgVer == 2)
         {
            _loc4_ = _loc3_.getData()["MazeRole"];
         }
         else
         {
            _loc4_ = JSON.parse(_loc3_.getData()["MazeRole"]);
         }
         for each(var _loc2_:Object in _loc4_)
         {
            if(_loc2_.roleId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function onRegister() : void
      {
      }
   }
}

