package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class ExtractConsumeVo extends VoBasic
   {
      
      public var consume_count:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var types:Array;
      
      public var counts:Array;
      
      public var subTypes:Array;
      
      public function ExtractConsumeVo(param1:Object)
      {
         super();
         consume_type = param1.consume_type;
         consume_subType = param1.consume_subType;
         consume_count = param1.consume_count;
         types = consume_type.split(";");
         counts = consume_count.split(";");
         subTypes = consume_subType.split(";");
      }
      
      public function getItemId() : Number
      {
         return Number(subTypes[types.indexOf("item")]);
      }
      
      public function getItemNumber() : Number
      {
         return Number(counts[types.indexOf("item")]);
      }
      
      public function hasMoney(param1:String) : Boolean
      {
         return subTypes.indexOf(param1) >= 0;
      }
      
      public function getMoney(param1:String) : Number
      {
         return Number(counts[subTypes.indexOf(param1)]);
      }
      
      public function getItemIds() : Array
      {
         var _loc1_:String = subTypes[types.indexOf("item")];
         return _loc1_.split(",");
      }
      
      public function getItemNumbers() : Array
      {
         var _loc1_:String = String(counts[types.indexOf("item")]);
         return _loc1_.split(",");
      }
   }
}

