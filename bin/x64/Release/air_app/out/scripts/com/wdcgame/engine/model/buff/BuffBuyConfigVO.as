package com.wdcgame.engine.model.buff
{
   import com.wdcgame.utils.VoBasic;
   
   public class BuffBuyConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var buffSceneId:Vector.<int>;
      
      public var consume_type:Number;
      
      public var consume_subType:Array;
      
      public var consume_count:String;
      
      public var dayPurchaseMaxNum:uint;
      
      public var describe:String;
      
      public var icon:String;
      
      public var swf:String;
      
      public function BuffBuyConfigVO()
      {
         super();
      }
   }
}

