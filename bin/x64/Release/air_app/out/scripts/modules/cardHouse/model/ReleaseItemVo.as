package modules.cardHouse.model
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   
   public class ReleaseItemVo extends VoBasic
   {
      
      public var id:int;
      
      public var rid:String;
      
      public var uid:String;
      
      public var entityId:String;
      
      public var userdata:Object;
      
      public var enterCount:int;
      
      public var failCount:int;
      
      public var successCount:int;
      
      public var newEnterCount:int;
      
      public var newFailCount:int;
      
      public var newSuccessCount:int;
      
      public var updateTime:Number;
      
      public function ReleaseItemVo()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         id = param1.id;
         rid = param1.rid;
         uid = param1.uid;
         entityId = param1.entityId;
         userdata = param1.userdata;
         enterCount = param1.enterCount || 0;
         failCount = param1.failCount || 0;
         successCount = param1.failCount || 0;
         newEnterCount = param1.newEnterCount || 0;
         newFailCount = param1.newFailCount || 0;
         newSuccessCount = param1.newSuccessCount || 0;
         updateTime = param1.updateTime || 0;
      }
      
      public function setZero() : void
      {
         newEnterCount = 0;
         newFailCount = 0;
         newSuccessCount = 0;
      }
      
      public function get mapId() : int
      {
         return userdata.landformId || 1;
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

