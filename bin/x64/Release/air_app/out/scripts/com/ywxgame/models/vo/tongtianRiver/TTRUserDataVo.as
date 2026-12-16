package com.ywxgame.models.vo.tongtianRiver
{
   import com.wdcgame.utils.VoBasic;
   
   public class TTRUserDataVo extends VoBasic
   {
      
      public var charId:Number;
      
      public var fightPower:Number;
      
      public var level:Number;
      
      public var leagueName:String;
      
      public var name:String;
      
      public function TTRUserDataVo(param1:Object)
      {
         super();
         this.buildFromObject(param1);
      }
   }
}

