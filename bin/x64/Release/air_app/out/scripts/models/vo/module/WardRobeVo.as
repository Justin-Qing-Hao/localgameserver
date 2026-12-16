package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WardRobeVo extends VoBasic
   {
      
      public var skinIndex:Array;
      
      public var dungeonId:Number;
      
      public var id:Number;
      
      public var consume_subType:Number;
      
      public var consume_count:Number;
      
      public var roleConditions:Number;
      
      public var consume_type:String;
      
      public var skinId:Number;
      
      public var name:String;
      
      public var type:String;
      
      public var part:String;
      
      public var wardRobePart:String;
      
      public var usefulLife:Number;
      
      public var order:Number;
      
      public var isDoublePlayer:int;
      
      public function WardRobeVo()
      {
         super();
      }
   }
}

