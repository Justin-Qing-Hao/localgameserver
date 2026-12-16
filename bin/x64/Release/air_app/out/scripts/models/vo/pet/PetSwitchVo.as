package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetSwitchVo extends VoBasic
   {
      
      public var id:Number;
      
      public var level:Number;
      
      public var consume_type:String;
      
      public var consume_count:String;
      
      public var consume_subType:String;
      
      public var switchId:Number;
      
      public function PetSwitchVo()
      {
         super();
      }
   }
}

