package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetTrainMaxVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var trainMax:int;
      
      public var tips:String;
      
      public function PetTrainMaxVo()
      {
         super();
      }
   }
}

