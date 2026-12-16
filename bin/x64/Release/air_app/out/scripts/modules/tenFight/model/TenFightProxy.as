package modules.tenFight.model
{
   import com.ywxgame.models.manager.HaloManager;
   import models.vo.module.ItemVoManager;
   import modules.teamThree.model.TeamThreeProxy;
   import modules.utils.Unify;
   
   public class TenFightProxy extends TeamThreeProxy
   {
      
      private var dungeonId:int = 1;
      
      public function TenFightProxy(param1:String = null, param2:Object = null)
      {
         super("TeamThreeProxy",param2);
      }
      
      public function requestDungeonId() : void
      {
         sendMessage("scene.haloHandler.getDungeonId",getDungeonIdBack);
      }
      
      private function getDungeonIdBack(param1:Object) : void
      {
         dungeonId = param1.dungeonId;
         facade.sendNotification("UPDATE_DUNGEONID",dungeonId);
      }
      
      public function get param() : Object
      {
         return {
            "dungeonId":dungeonId,
            "type":"halo"
         };
      }
      
      public function create() : void
      {
         this.createRoom(param);
      }
      
      public function enterHall(param1:Object) : void
      {
         var _loc2_:Object = ItemVoManager.getIns().getLevelConfigVo(dungeonId);
         if(_loc2_)
         {
            this.refreshHall(param);
         }
         else
         {
            alert(0,"十绝阵暂时关闭");
         }
      }
      
      public function changeSeat(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.changeSeat",changeSeatBack,param1);
      }
      
      private function changeSeatBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function changeSeatSwap(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.swapSeat",changeSeatSwapBack,param1);
      }
      
      private function changeSeatSwapBack(param1:Object) : void
      {
         trace(param1);
      }
      
      override public function buy(param1:Object) : void
      {
         var data:Object = param1;
         againSure(0,Unify.tip(910,data.money)).backFunction = (function():*
         {
            var delay:Function;
            return delay = function():void
            {
               sendMessage("scene.haloHandler.buyHaloRewardCnt",buyBack,data);
            };
         })();
      }
      
      private function buyBack(param1:Object) : void
      {
         dungeonId = param1.dungeonId;
         HaloManager.getIns().updateRewardRemain(param1.haloRewardCnt);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         this.alert(0,"购买成功");
      }
   }
}

