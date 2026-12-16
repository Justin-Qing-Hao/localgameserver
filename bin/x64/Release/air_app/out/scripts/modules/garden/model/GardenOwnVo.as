package modules.garden.model
{
   import com.wdcgame.utils.VoBasic;
   import models.GameData;
   import modules.utils.Unify;
   
   public class GardenOwnVo extends VoBasic
   {
      
      public var soil:Object;
      
      public var userdata:Object;
      
      public var soilCnt:int;
      
      public var uid:Number;
      
      public var soilIndex:int;
      
      public var protectEndTime:Number;
      
      public var serverTime:Number;
      
      public function GardenOwnVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:SoilVo = null;
         super.buildFromObject(param1);
         if(param1.hasOwnProperty("soil"))
         {
            for(var _loc3_:String in param1.soil)
            {
               _loc2_ = new SoilVo();
               _loc2_.soilPos = int(_loc3_);
               _loc2_.buildFromObject(param1.soil[_loc3_]);
               soil[_loc3_] = _loc2_;
            }
         }
         if(!userdata.hasOwnProperty("name"))
         {
            userdata["name"] = Unify.noName;
         }
         userdata["uid"] = uid;
         if(param1.hasOwnProperty("soilIndex"))
         {
            soilIndex = param1.soilIndex;
         }
         else
         {
            soilIndex = param1.soilIndex;
         }
      }
      
      public function get isMyGarden() : Boolean
      {
         return uid == GameData.uid;
      }
      
      public function removeEnergyTime() : void
      {
         protectEndTime = 0;
      }
      
      public function get remainEnergyTime() : Number
      {
         return (protectEndTime - serverTime) / 1000;
      }
   }
}

