package dragonBones.objects
{
   public final class SlotData
   {
      
      public var name:String;
      
      public var parent:String;
      
      public var zOrder:Number;
      
      public var blendMode:String;
      
      public var displayIndex:int;
      
      public var displayDataList:Vector.<DisplayData>;
      
      public function SlotData()
      {
         super();
         displayDataList = new Vector.<DisplayData>(0,true);
         zOrder = 0;
      }
      
      public function dispose() : void
      {
         displayDataList.fixed = false;
         displayDataList.length = 0;
      }
      
      public function addDisplayData(param1:DisplayData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(displayDataList.indexOf(param1) < 0)
         {
            displayDataList.fixed = false;
            displayDataList[displayDataList.length] = param1;
            displayDataList.fixed = true;
            return;
         }
         throw new ArgumentError();
      }
      
      public function getDisplayData(param1:String) : DisplayData
      {
         var _loc2_:int = int(displayDataList.length);
         while(_loc2_--)
         {
            if(displayDataList[_loc2_].name == param1)
            {
               return displayDataList[_loc2_];
            }
         }
         return null;
      }
   }
}

