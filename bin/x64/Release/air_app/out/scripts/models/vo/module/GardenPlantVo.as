package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class GardenPlantVo extends VoBasic
   {
      
      public var id:Number;
      
      public var seedPropId:Number;
      
      public var fruiCount:Number;
      
      public var name:String;
      
      public var url:String;
      
      public var icon:String;
      
      public var fertilizePropId:Number;
      
      public var fertilizePropNum:Number;
      
      public var wateringNum:Number;
      
      public var cd:Number;
      
      public var targetId:Number;
      
      public var fertilizeNum:Number;
      
      public var order:Number = 0;
      
      public var ownSeedNum:Number = 0;
      
      public var logMyReap:String;
      
      public var logMyFerti:String;
      
      public var logHisFerti:String;
      
      public var logHisWater:String;
      
      public function GardenPlantVo()
      {
         super();
      }
   }
}

