package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MakeCakeVo extends VoBasic
   {
      
      public var id:Number;
      
      public var consume_count:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var describe1:String;
      
      public var describe2:String;
      
      public var describe3:String;
      
      public var describe4:String;
      
      public var reward_type:String;
      
      public var reward_subType:String;
      
      public var reward_count:String;
      
      public var ticket:Number;
      
      public var isEnd:Number;
      
      public function MakeCakeVo()
      {
         super();
      }
   }
}

