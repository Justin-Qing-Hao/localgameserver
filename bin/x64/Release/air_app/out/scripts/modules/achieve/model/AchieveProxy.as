package modules.achieve.model
{
   import localachievement.AchievementBridge;
   import modules.task.model.TaskProxy;
   
   public class AchieveProxy extends TaskProxy
   {
      
      public static const NAME:String = "AchieveProxy";
      
      public var onePageNum:int = 8;
      
      private var index:int = 0;
      
      private var vos:Array;
      
      public function AchieveProxy(param1:String = null, param2:Object = null)
      {
         super("AchieveProxy",param2);
         AchievementBridge.refresh(this);
      }
      
      override protected function commitBack(param1:Object) : void
      {
         AchievementBridge.back(this,param1);
      }
      
      public function reward(param1:Object) : void
      {
         AchievementBridge.reward(this,param1);
      }
      
      public function rewardBack(param1:Object) : void
      {
         AchievementBridge.back(this,param1);
      }
      
      public function getMyRank(param1:Object) : void
      {
         sendMessage("scene.rankHandler.getMyAchievementRank",getMyRankBack,param1);
      }
      
      private function getMyRankBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY_RANK",param1);
      }
      
      public function getAllRank(param1:Object) : void
      {
         sendMessage("scene.rankHandler.getRank",getAllRankBack,param1);
      }
      
      public function getAllRankBack(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:Array = param1.rows;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc6_[_loc5_] = JSON.parse(_loc6_[_loc5_]);
            _loc4_ = _loc6_[_loc5_];
            _loc4_["rank"] = _loc5_ + onePageNum * (param1.page - 1);
            _loc5_++;
         }
         var _loc3_:int = int(_loc6_[0].score);
         var _loc2_:int = int(_loc6_[0].rank);
         _loc5_ = 1;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc5_];
            if(_loc4_.score == _loc3_)
            {
               _loc4_.rank = _loc2_;
            }
            else
            {
               _loc3_ = int(_loc6_[_loc5_].score);
               _loc2_ = int(_loc6_[_loc5_].rank);
            }
            _loc5_++;
         }
         facade.sendNotification("RANK_UPDATE",param1);
      }
   }
}

