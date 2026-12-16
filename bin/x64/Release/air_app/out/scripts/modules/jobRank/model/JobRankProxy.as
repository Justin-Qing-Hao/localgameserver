package modules.jobRank.model
{
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class JobRankProxy extends RequestProxy
   {
      
      public static const NAME:String = "JobRankProxy";
      
      public static const onePageNum:int = 8;
      
      protected static var rankData:Object;
      
      protected static var infoData:Object;
      
      protected static var newRankRewardState:int = 0;
      
      protected static var newRank:int = -1;
      
      protected static var fristFights:Object = {};
      
      public function JobRankProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function setRankData(param1:Object) : void
      {
         rankData = param1;
      }
      
      public static function isFristFight(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:int = Unify.getIdByCharId(param2);
         var _loc4_:int = int(fristFights[_loc3_]);
         if(_loc4_ > 0)
         {
            return _loc4_ == param1;
         }
         return false;
      }
      
      public static function checkRank(param1:int, param2:int) : int
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(rankData && param1 < 15)
         {
            _loc5_ = rankData.rows;
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc4_];
               if(_loc3_.score == param2)
               {
                  return _loc3_.rank;
               }
               _loc4_++;
            }
         }
         return param1;
      }
      
      public static function getRankTotal() : int
      {
         return infoData.newRankId;
      }
      
      public static function getOldRankId() : int
      {
         return infoData.oldRankId || 0;
      }
      
      public static function setNewRankRewardState(param1:int) : void
      {
         newRankRewardState = param1;
      }
      
      public static function getNewRankRewardState() : int
      {
         if(newRank >= 0 && newRank < 40)
         {
            return newRankRewardState;
         }
         return 0;
      }
      
      public static function setNewRank(param1:int) : void
      {
         newRank = param1;
      }
      
      public function getMyInfo(param1:Object) : void
      {
         sendMessage("scene.rankHandler.getMyRank",getMyInfoBack,param1);
      }
      
      protected function getMyInfoBack(param1:Object) : void
      {
         infoData = param1;
         facade.sendNotification("UPDATE_MY",param1);
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.rankHandler.getRank",getRankBack,param1);
      }
      
      public function getRankBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:Array = param1.rows;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc7_[_loc6_] = JSON.parse(_loc7_[_loc6_]);
            _loc5_ = _loc7_[_loc6_];
            _loc5_["rank"] = _loc6_ + 8 * (param1.page - 1);
            _loc6_++;
         }
         var _loc4_:int = int(_loc7_[0].score);
         var _loc3_:int = int(_loc7_[0].rank);
         if(_loc3_ == 0)
         {
            _loc2_ = Unify.getIdByCharId(_loc5_.charId);
            if(!fristFights[_loc2_])
            {
               fristFights[_loc2_] = _loc4_;
            }
         }
         _loc6_ = 1;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.score == _loc4_)
            {
               _loc5_.rank = _loc3_;
            }
            else
            {
               _loc4_ = int(_loc7_[_loc6_].score);
               _loc3_ = int(_loc7_[_loc6_].rank);
            }
            _loc6_++;
         }
         rankData = param1;
         if(param1.hasOwnProperty("newRankId"))
         {
            facade.sendNotification("UPDATE_RANK_NEWPLAYER",param1);
         }
         else
         {
            facade.sendNotification("RANK_UPDATE",param1);
         }
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.rankHandler.getNewRankRewards",getRewardBack,param1);
      }
      
      protected function getRewardBack(param1:Object) : void
      {
         setNewRankRewardState(2);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_REWARD");
      }
   }
}

