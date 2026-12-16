package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class RankVo extends VoBasic
   {
      
      public var uid:Number = 1;
      
      public var charId:Number;
      
      public var rank:Number = 1;
      
      public var name:String = "11";
      
      public var score:Number = 0;
      
      public function RankVo()
      {
         super();
      }
   }
}

