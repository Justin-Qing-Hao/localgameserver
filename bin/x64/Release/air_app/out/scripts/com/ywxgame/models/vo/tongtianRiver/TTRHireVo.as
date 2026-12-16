package com.ywxgame.models.vo.tongtianRiver
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.TTRManager;
   
   public class TTRHireVo extends VoBasic
   {
      
      public var uid:Number;
      
      public var max:Number;
      
      public var count:Number;
      
      public var level:Number;
      
      public var charId:Number;
      
      public var fightPower:Number;
      
      public var name:String;
      
      public var initData:String;
      
      public function TTRHireVo(param1:Object)
      {
         super();
         this.buildFromObject(param1);
         max = TTRManager.getIns().commonVo.tongtianRiverHireNum;
      }
      
      public function get remain() : int
      {
         return max - count;
      }
   }
}

