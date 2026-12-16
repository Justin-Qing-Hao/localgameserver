package dragonBones.objects
{
   import flash.utils.Dictionary;
   
   public class DragonBonesData
   {
      
      public var name:String;
      
      public var isGlobalData:Boolean;
      
      public var armatureDataList:Vector.<ArmatureData> = new Vector.<ArmatureData>(0,true);
      
      public var _displayDataDictionary:Dictionary = new Dictionary();
      
      public function DragonBonesData()
      {
         super();
      }
      
      public function dispose() : void
      {
         for each(var _loc1_:ArmatureData in armatureDataList)
         {
            _loc1_.dispose();
         }
         armatureDataList.fixed = false;
         armatureDataList.length = 0;
         armatureDataList = null;
         removeAllDisplayData();
         _displayDataDictionary = null;
      }
      
      public function getArmatureDataByName(param1:String) : ArmatureData
      {
         var _loc2_:int = int(armatureDataList.length);
         while(_loc2_--)
         {
            if(armatureDataList[_loc2_].name == param1)
            {
               return armatureDataList[_loc2_];
            }
         }
         return null;
      }
      
      public function addArmatureData(param1:ArmatureData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(armatureDataList.indexOf(param1) < 0)
         {
            armatureDataList.fixed = false;
            armatureDataList[armatureDataList.length] = param1;
            armatureDataList.fixed = true;
            return;
         }
         throw new ArgumentError();
      }
      
      public function removeArmatureData(param1:ArmatureData) : void
      {
         var _loc2_:int = armatureDataList.indexOf(param1);
         if(_loc2_ >= 0)
         {
            armatureDataList.fixed = false;
            armatureDataList.splice(_loc2_,1);
            armatureDataList.fixed = true;
         }
      }
      
      public function removeArmatureDataByName(param1:String) : void
      {
         var _loc2_:int = int(armatureDataList.length);
         while(_loc2_--)
         {
            if(armatureDataList[_loc2_].name == param1)
            {
               armatureDataList.fixed = false;
               armatureDataList.splice(_loc2_,1);
               armatureDataList.fixed = true;
            }
         }
      }
      
      public function getDisplayDataByName(param1:String) : DisplayData
      {
         return _displayDataDictionary[param1];
      }
      
      public function addDisplayData(param1:DisplayData) : void
      {
         _displayDataDictionary[param1.name] = param1;
      }
      
      public function removeDisplayDataByName(param1:String) : void
      {
         delete _displayDataDictionary[param1];
      }
      
      public function removeAllDisplayData() : void
      {
         for(var _loc1_:String in _displayDataDictionary)
         {
            delete _displayDataDictionary[_loc1_];
         }
      }
   }
}

