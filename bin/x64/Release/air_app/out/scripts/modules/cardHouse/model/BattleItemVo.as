package modules.cardHouse.model
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandformBoothVo;
   
   public class BattleItemVo extends VoBasic
   {
      
      public var landformBoothVo:LandformBoothVo;
      
      public var status:int = 0;
      
      public var userdata:Object;
      
      public var mapId:int = 1;
      
      public function BattleItemVo()
      {
         super();
      }
      
      public function get defensiveLevel() : int
      {
         return userdata.defensiveLevel || 1;
      }
      
      public function get defensive() : int
      {
         return userdata.defensive || 1;
      }
      
      public function getMapResourceId() : int
      {
         return ItemVoManager.getIns().getConfigVoById(mapId,"Landform").resourcesId;
      }
   }
}

