package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import models.managers.UserModelManager;
   
   public class AchievementRewardVo extends VoBasic
   {
      
      public var id:Number;
      
      public var achievementPoints:Number;
      
      public var type:Number;
      
      public var subType:String;
      
      public var count:String;
      
      public var icon:String;
      
      public var describe:String;
      
      public function AchievementRewardVo()
      {
         super();
      }
      
      public function get order() : int
      {
         var _loc4_:Boolean = false;
         var _loc5_:int = achievementPoints;
         var _loc3_:Object = UserModelManager.getIns().getCurretPlayerInfo().achieveReward;
         var _loc2_:Number = Number(UserModelManager.getIns().getCurretPlayerInfo().achievementPoints || 0);
         var _loc1_:Boolean = Boolean(_loc3_[id]);
         if(_loc1_)
         {
            _loc5_ = achievementPoints + 100000;
         }
         else
         {
            _loc4_ = _loc2_ >= achievementPoints;
            if(_loc4_)
            {
               _loc5_ = achievementPoints - 100000;
            }
         }
         return _loc5_;
      }
   }
}

