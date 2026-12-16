package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ChapterRoleTalentVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var levelMax:Number;
      
      public var attributeT1:String;
      
      public var attributeV1:String;
      
      public var type:String;
      
      public var subType:Number;
      
      public var count:Number;
      
      public var skillId:String;
      
      public var icon:String;
      
      public var preTalent:String;
      
      public var describe:String;
      
      public var preTalentTotal:String;
      
      public var talentTotalNum:Number;
      
      public function ChapterRoleTalentVo()
      {
         super();
      }
   }
}

