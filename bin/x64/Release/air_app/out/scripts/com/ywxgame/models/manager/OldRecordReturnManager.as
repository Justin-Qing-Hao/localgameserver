package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.DateModelManager;
   import models.vo.module.OldRecordReturnVo;
   import models.vo.module.OldRecordRewardVo;
   import modules.utils.Unify;
   
   public class OldRecordReturnManager extends Singleton
   {
      
      private var data:Object;
      
      private var vo:OldRecordReturnVo;
      
      private var invitee:Object;
      
      public function OldRecordReturnManager()
      {
         super();
      }
      
      public static function getIns() : OldRecordReturnManager
      {
         return Singleton.getIns(OldRecordReturnManager);
      }
      
      public function initData(param1:Object) : void
      {
         vo = Unify.vo(1,"OldRecordReturn");
         if(param1.hasOwnProperty("oldRecordReturn"))
         {
            this.data = param1.oldRecordReturn;
         }
         if(param1.invitee)
         {
            invitee = param1.invitee;
         }
      }
      
      public function get returnVo() : OldRecordReturnVo
      {
         return vo;
      }
      
      public function get canRewardCnt() : Number
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = score;
         var _loc3_:Array = vo.rewradReceiveNum.split(";");
         var _loc1_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc6_].split(",");
            if(_loc5_ < int(_loc4_[0]))
            {
               if(_loc6_ == 0)
               {
                  _loc1_ = 0;
               }
               else
               {
                  _loc1_ = int(_loc3_[_loc6_ - 1].split(",")[1]);
               }
               break;
            }
            _loc6_++;
         }
         var _loc2_:Array = _loc3_[_loc3_.length - 1].split(",");
         if(_loc5_ >= int(_loc2_[0]))
         {
            _loc1_ = int(_loc2_[1]);
         }
         return _loc1_;
      }
      
      public function get showRewardCnt() : String
      {
         if(rewardCnt == canRewardCnt && rewardCnt == 0)
         {
            return "0";
         }
         return rewardCnt + "/" + canRewardCnt;
      }
      
      public function get hasReward() : Boolean
      {
         if(data == null)
         {
            return false;
         }
         var _loc1_:Boolean = rewardCnt != canRewardCnt;
         if(_loc1_ == true)
         {
            return true;
         }
         return TaskManager.getIns().checkOldRecordTaskIsComplete();
      }
      
      public function get showOverTime() : String
      {
         return DateModelManager.getIns().getFullDateTime(expiredTime);
      }
      
      public function get rewardIds() : Array
      {
         var _loc1_:OldRecordRewardVo = Unify.vo(oldDungeonId,"OldRecordReward");
         return _loc1_.rewardId.split(";");
      }
      
      public function addScore(param1:int) : void
      {
         data.score += param1;
      }
      
      public function hasGetReward(param1:int) : Boolean
      {
         return data.reward == null ? false : data.reward[param1];
      }
      
      public function get activityId() : Number
      {
         return data.activityId;
      }
      
      public function get code() : String
      {
         return data.code;
      }
      
      public function get time() : Number
      {
         return data.time;
      }
      
      public function get score() : Number
      {
         return data.score;
      }
      
      public function get rewardCnt() : Number
      {
         return data.rewardCnt;
      }
      
      public function get expiredTime() : Number
      {
         return data.expiredTime;
      }
      
      public function get isOldRecord() : Number
      {
         return data.isOldRecord;
      }
      
      public function get oldDungeonId() : Number
      {
         return data.oldDungeonId;
      }
      
      public function get inviteRid() : String
      {
         return data.inviteRid;
      }
      
      public function get inviteRewardCnt() : Number
      {
         return data.inviteRewardCnt;
      }
      
      public function get oldRecordLoginCnt() : Number
      {
         return data.oldRecordLoginCnt;
      }
      
      public function get inviteeRedPoint() : Boolean
      {
         var _loc2_:Object = null;
         var _loc1_:int = vo.invitedReturnPoint;
         if(invitee)
         {
            for(var _loc3_:String in invitee)
            {
               _loc2_ = invitee[_loc3_];
               if(_loc2_.reward == 0 && _loc2_.score >= _loc1_)
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

