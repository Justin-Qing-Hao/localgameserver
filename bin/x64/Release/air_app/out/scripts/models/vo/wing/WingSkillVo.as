package models.vo.wing
{
   import com.wdcgame.utils.VoBasic;
   
   public class WingSkillVo extends VoBasic
   {
      
      public var consume_subType:String;
      
      public var consume_type:String;
      
      public var consume_count:String;
      
      public var id:Number;
      
      public var originalWingSkillId:Number;
      
      public var describe:String;
      
      public var lev:Number;
      
      public var wingLev:String;
      
      public var nextSkillId:Number;
      
      public var name:String;
      
      public function WingSkillVo()
      {
         super();
      }
   }
}

