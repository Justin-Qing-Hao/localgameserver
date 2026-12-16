package modules.cyclicTrial.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import models.vo.module.CyclicTrialVo;
   import modules.jobRank.model.JobRankProxy;
   import modules.utils.Unify;
   
   public class CyclicTrialProxy extends JobRankProxy
   {
      
      public static const NAME:String = "CyclicTrialProxy";
      
      private static var _help:CyclicTrialVo;
      
      private static var voteData:Object;
      
      public function CyclicTrialProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function get help() : CyclicTrialVo
      {
         if(!_help)
         {
            _help = Unify.vo(1,"CyclicTrial");
         }
         return _help;
      }
      
      public static function getLevelName(param1:int) : String
      {
         var _loc2_:Array = help.describe.split(";");
         var _loc4_:int = Math.floor(param1 / 10000);
         _loc4_ = _loc4_ - 21;
         return _loc4_ >= 0 ? _loc2_[_loc4_] : "测试数据";
      }
      
      override public function getReward(param1:Object) : void
      {
         sendMessage("scene.rebirthTowerHandler.getReward",getRewardBack,param1);
      }
      
      override protected function getRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         ActivityManager.getIns().updateCyclicTrial(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      override public function getRank(param1:Object) : void
      {
         sendMessage("scene.rebirthTowerHandler.getRank",getRankBack,param1);
      }
      
      public function getVote(param1:Object) : void
      {
         if(Unify.hasCdTime("CyclicTrialProxy",10,""))
         {
            this.updateData();
            return;
         }
         sendMessage("scene.rebirthTowerHandler.getVoteInfo",getVoteBack,param1);
      }
      
      public function getVoteBack(param1:Object) : void
      {
         voteData = param1;
         this.updateData();
      }
      
      public function setVote(param1:Object) : void
      {
         sendMessage("scene.rebirthTowerHandler.vote",setVoteBack,param1);
      }
      
      public function setVoteBack(param1:Object) : void
      {
         voteData = param1;
         this.updateData();
      }
      
      public function updateData() : void
      {
         var _loc4_:String = null;
         var _loc1_:int = 0;
         var _loc3_:Object = voteData.vote;
         for(var _loc5_:String in _loc3_)
         {
            _loc1_ += int(_loc3_[_loc5_]);
         }
         var _loc2_:Object = {"voteNum":voteData.voteNum};
         for(_loc5_ in _loc3_)
         {
            _loc4_ = _loc3_[_loc5_] + "(" + (_loc3_[_loc5_] / _loc1_ * 100).toFixed(2) + "%)";
            _loc2_[_loc5_] = _loc4_;
         }
         facade.sendNotification("UPDATE_VOTE",_loc2_);
      }
   }
}

