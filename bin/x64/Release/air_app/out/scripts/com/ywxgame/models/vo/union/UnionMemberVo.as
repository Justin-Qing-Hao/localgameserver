package com.ywxgame.models.vo.union
{
   import com.wdcgame.utils.VoBasic;
   import models.GameData;
   import models.managers.DateModelManager;
   
   public class UnionMemberVo extends VoBasic
   {
      
      public var uid:Number;
      
      public var job:Number;
      
      public var charId:Number;
      
      public var level:Number;
      
      public var name:String;
      
      public var power:Number;
      
      public var totalDevote:Number = 0;
      
      public var weekDevote:Number = 0;
      
      public var createTime:Number;
      
      public var lastLoginTime:Number;
      
      public var devoteTime:Number = 0;
      
      public var leagueWarApply:Number = 0;
      
      public var leagueWarCampaign:Number = 0;
      
      public var leagueWarVote:Number = 0;
      
      public function UnionMemberVo()
      {
         super();
      }
      
      public function get jobName() : String
      {
         var _loc1_:Array = ["盟主","副盟主","护法","精英","成员","见习"];
         return _loc1_[job];
      }
      
      public function get leaveTime() : String
      {
         return DateModelManager.getIns().loginShow(lastLoginTime);
      }
      
      public function get joinDay() : int
      {
         var _loc1_:Number = (GameData.serverTime - createTime) / 1000;
         return int(Math.round(_loc1_ / 86400));
      }
      
      public function get prevDevoteTime() : String
      {
         if(devoteTime > 0)
         {
            return "最近贡献时间：" + DateModelManager.getIns().getFullDateTime(devoteTime);
         }
         return "";
      }
   }
}

