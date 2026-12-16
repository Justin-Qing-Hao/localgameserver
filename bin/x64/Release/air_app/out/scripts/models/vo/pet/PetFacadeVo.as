package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetFacadeVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var attributeT:String;
      
      public var attributeV:String;
      
      public var petResourceId:Number;
      
      public var petResource_female:Number;
      
      public var petResource_male:Number;
      
      public var horseResourceId:Number;
      
      public var horseResource_female:Number;
      
      public var horseResource_male:Number;
      
      public var iconHead_female:String;
      
      public var iconHead_male:String;
      
      public var hpMax:Number = 0;
      
      public var mpMax:Number = 0;
      
      public var atk:Number = 0;
      
      public var phyDef:Number = 0;
      
      public var hit:Number = 0;
      
      public var dodge:Number = 0;
      
      public var critical:Number = 0;
      
      public var toughness:Number = 0;
      
      public var lucky:Number = 0;
      
      public var guardian:Number = 0;
      
      public var reHP:Number = 0;
      
      public var reMP:Number = 0;
      
      public var petSkillChange:String;
      
      public var petHorseSkillChange:String;
      
      public function PetFacadeVo()
      {
         super();
      }
   }
}

