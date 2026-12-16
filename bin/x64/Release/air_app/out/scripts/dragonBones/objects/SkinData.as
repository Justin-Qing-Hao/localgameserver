package dragonBones.objects
{
   public final class SkinData
   {
      
      public var name:String;
      
      public var slotDataList:Vector.<SlotData>;
      
      public function SkinData()
      {
         super();
         slotDataList = new Vector.<SlotData>(0,true);
      }
      
      public function dispose() : void
      {
         var _loc1_:int = int(slotDataList.length);
         while(_loc1_--)
         {
            slotDataList[_loc1_].dispose();
         }
         slotDataList.fixed = false;
         slotDataList.length = 0;
         slotDataList = null;
      }
      
      public function getSlotData(param1:String) : SlotData
      {
         var _loc2_:int = int(slotDataList.length);
         while(_loc2_--)
         {
            if(slotDataList[_loc2_].name == param1)
            {
               return slotDataList[_loc2_];
            }
         }
         return null;
      }
      
      public function addSlotData(param1:SlotData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(slotDataList.indexOf(param1) < 0)
         {
            slotDataList.fixed = false;
            slotDataList[slotDataList.length] = param1;
            slotDataList.fixed = true;
            return;
         }
         throw new ArgumentError();
      }
   }
}

