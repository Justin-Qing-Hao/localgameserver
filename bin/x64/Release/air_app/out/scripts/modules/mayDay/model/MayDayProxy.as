package modules.mayDay.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.MayDayManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WorkersDayVo;
   import modules.utils.Unify;
   
   public class MayDayProxy extends RequestProxy
   {
      
      public static const NAME:String = "MayDayProxy";
      
      private static var rankData:Object;
      
      public function MayDayProxy(param1:String = null, param2:Object = null)
      {
         super("MayDayProxy",param2);
      }
      
      public static function get workerDayVo() : WorkersDayVo
      {
         return ItemVoManager.getIns().getConfigVoById(1,"WorkersDay") as WorkersDayVo;
      }
      
      public function beginKill(param1:Object) : void
      {
         sendMessage("scene.activityHandler.beginKillPest",beginKillBack,param1);
      }
      
      private function beginKillBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         startKill();
      }
      
      public function beginKillWithTicket(param1:Object) : void
      {
         var data:Object = param1;
         var money:int = workerDayVo.challengeAgainTicket;
         if(Unify.checkTicket(money))
         {
            againSure(0,"确定花费" + money + "点券再次挑战吗？").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  sendMessage("scene.activityHandler.beginKillPestWithTicket",beginKillWithTicketBack,data);
               };
            })();
         }
      }
      
      private function beginKillWithTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         startKill();
      }
      
      public function endKill(param1:Object) : void
      {
         sendMessage("scene.activityHandler.endKillPest",endKillBack,param1);
      }
      
      private function endKillBack(param1:Object) : void
      {
         MayDayManager.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
      }
      
      private function startKill() : void
      {
         facade.sendNotification("start kill");
      }
      
      public function getReward1(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getWorksMoneyReward",getReward1Back,param1);
      }
      
      private function getReward1Back(param1:Object) : void
      {
         this.updateSaveData(param1);
         MayDayManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_REWARD");
      }
      
      public function getReward2(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getKillPestRankReward",getReward2Back,param1);
      }
      
      private function getReward2Back(param1:Object) : void
      {
         this.updateSaveData(param1);
         MayDayManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_REWARD");
      }
      
      public function getRank(param1:Object) : void
      {
         var _loc2_:String = Unify.nameAddRid("mayDay");
         if(getTimerCountDown(_loc2_,countdown).time == countdown)
         {
            sendMessage("scene.activityHandler.getKillPestRank",getRankBack,param1);
         }
         else
         {
            getRankBack(rankData);
         }
      }
      
      private function getRankBack(param1:Object) : void
      {
         rankData = param1;
         facade.sendNotification("UPDATE_RANK",param1);
      }
   }
}

