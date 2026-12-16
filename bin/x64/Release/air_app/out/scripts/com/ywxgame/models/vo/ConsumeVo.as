package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class ConsumeVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:String;
      
      public var colorItem:uint;
      
      public var colorCoin:uint;
      
      public var hasItem:Boolean;
      
      public var hasCoin:Boolean;
      
      public var numFormat:String;
      
      public var num:int;
      
      public var ownNum:int;
      
      public function ConsumeVo()
      {
         super();
      }
   }
}

