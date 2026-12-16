package models.vo.refine
{
   import com.wdcgame.utils.VoBasic;
   
   public class EquRefineVo extends VoBasic
   {
      
      public var id:Number;
      
      public var series:Number;
      
      public var refineLev:Number;
      
      public var consume_subType:String;
      
      public var consume_type:String;
      
      public var consume_count:String;
      
      public var refineName:String;
      
      public function EquRefineVo()
      {
         super();
      }
   }
}

