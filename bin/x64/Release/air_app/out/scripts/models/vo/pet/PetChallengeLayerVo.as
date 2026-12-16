package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetChallengeLayerVo extends VoBasic
   {
      
      public var resetNumber:Number;
      
      public var resetTicket:Number;
      
      public var powerLimit:Number;
      
      public var maxPetLevel:Number;
      
      public var id:Number;
      
      public var startId:Number;
      
      public var passId:Number;
      
      public var layerName:String = "";
      
      public var returnCD:Number;
      
      public function PetChallengeLayerVo()
      {
         super();
      }
   }
}

