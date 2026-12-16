package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetSkillConfigVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var startLevel:int;
      
      public var weight:int;
      
      public var resourceId:int;
      
      public var levelMax:int;
      
      public var petLevel:String;
      
      public var petPerksUpNum:String;
      
      public function PetSkillConfigVo()
      {
         super();
      }
   }
}

