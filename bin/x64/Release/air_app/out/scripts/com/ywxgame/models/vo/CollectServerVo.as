package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   import models.GameData;
   
   public class CollectServerVo extends VoBasic
   {
      
      public var collectId:Number;
      
      public var createTime:Number;
      
      public var finishTime:Number;
      
      public var gear:Number;
      
      public var outputCount:Number;
      
      public var petEntityId:String;
      
      public var reward:Number;
      
      public function CollectServerVo()
      {
         super();
      }
      
      public function get remainTime() : Number
      {
         return finishTime - GameData.serverTime;
      }
   }
}

