package dragonBones.objects
{
   public final class ArmatureData
   {
      
      public var name:String;
      
      public var boneDataList:Vector.<BoneData>;
      
      public var skinDataList:Vector.<SkinData>;
      
      public var slotDataList:Vector.<SlotData>;
      
      public var animationDataList:Vector.<AnimationData>;
      
      public function ArmatureData()
      {
         super();
         boneDataList = new Vector.<BoneData>(0,true);
         skinDataList = new Vector.<SkinData>(0,true);
         slotDataList = new Vector.<SlotData>(0,true);
         animationDataList = new Vector.<AnimationData>(0,true);
      }
      
      public function setSkinData(param1:String) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:SkinData = null;
         var _loc2_:SlotData = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         _loc7_ = 0;
         _loc4_ = int(slotDataList.length);
         while(_loc7_ < _loc4_)
         {
            slotDataList[_loc7_].dispose();
            _loc7_++;
         }
         if(!param1 && skinDataList.length > 0)
         {
            _loc3_ = skinDataList[0];
         }
         else
         {
            _loc7_ = 0;
            _loc4_ = int(skinDataList.length);
            while(_loc7_ < _loc4_)
            {
               if(skinDataList[_loc7_].name == param1)
               {
                  _loc3_ = skinDataList[_loc7_];
                  break;
               }
               _loc7_++;
            }
         }
         if(_loc3_)
         {
            _loc7_ = 0;
            _loc4_ = int(_loc3_.slotDataList.length);
            while(_loc7_ < _loc4_)
            {
               _loc2_ = getSlotData(_loc3_.slotDataList[_loc7_].name);
               if(_loc2_)
               {
                  _loc6_ = 0;
                  _loc5_ = int(_loc3_.slotDataList[_loc7_].displayDataList.length);
                  while(_loc6_ < _loc5_)
                  {
                     _loc2_.addDisplayData(_loc3_.slotDataList[_loc7_].displayDataList[_loc6_]);
                     _loc6_++;
                  }
               }
               _loc7_++;
            }
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:int = int(boneDataList.length);
         while(_loc1_--)
         {
            boneDataList[_loc1_].dispose();
         }
         _loc1_ = int(skinDataList.length);
         while(_loc1_--)
         {
            skinDataList[_loc1_].dispose();
         }
         _loc1_ = int(slotDataList.length);
         while(_loc1_--)
         {
            slotDataList[_loc1_].dispose();
         }
         _loc1_ = int(animationDataList.length);
         while(_loc1_--)
         {
            animationDataList[_loc1_].dispose();
         }
         boneDataList.fixed = false;
         boneDataList.length = 0;
         skinDataList.fixed = false;
         skinDataList.length = 0;
         slotDataList.fixed = false;
         slotDataList.length = 0;
         animationDataList.fixed = false;
         animationDataList.length = 0;
         boneDataList = null;
         skinDataList = null;
         slotDataList = null;
         animationDataList = null;
      }
      
      public function getBoneData(param1:String) : BoneData
      {
         var _loc2_:int = int(boneDataList.length);
         while(_loc2_--)
         {
            if(boneDataList[_loc2_].name == param1)
            {
               return boneDataList[_loc2_];
            }
         }
         return null;
      }
      
      public function getSlotData(param1:String) : SlotData
      {
         if(!param1 && slotDataList.length > 0)
         {
            return slotDataList[0];
         }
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
      
      public function getSkinData(param1:String) : SkinData
      {
         if(!param1 && skinDataList.length > 0)
         {
            return skinDataList[0];
         }
         var _loc2_:int = int(skinDataList.length);
         while(_loc2_--)
         {
            if(skinDataList[_loc2_].name == param1)
            {
               return skinDataList[_loc2_];
            }
         }
         return null;
      }
      
      public function getAnimationData(param1:String) : AnimationData
      {
         var _loc2_:int = int(animationDataList.length);
         while(_loc2_--)
         {
            if(animationDataList[_loc2_].name == param1)
            {
               return animationDataList[_loc2_];
            }
         }
         return null;
      }
      
      public function addBoneData(param1:BoneData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(boneDataList.indexOf(param1) < 0)
         {
            boneDataList.fixed = false;
            boneDataList[boneDataList.length] = param1;
            boneDataList.fixed = true;
            return;
         }
         throw new ArgumentError();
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
      
      public function addSkinData(param1:SkinData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(skinDataList.indexOf(param1) < 0)
         {
            skinDataList.fixed = false;
            skinDataList[skinDataList.length] = param1;
            skinDataList.fixed = true;
            return;
         }
         throw new ArgumentError();
      }
      
      public function addAnimationData(param1:AnimationData) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(animationDataList.indexOf(param1) < 0)
         {
            animationDataList.fixed = false;
            animationDataList[animationDataList.length] = param1;
            animationDataList.fixed = true;
         }
      }
      
      public function sortBoneDataList() : void
      {
         var _loc4_:BoneData = null;
         var _loc1_:int = 0;
         var _loc3_:BoneData = null;
         var _loc5_:int = int(boneDataList.length);
         if(_loc5_ == 0)
         {
            return;
         }
         var _loc2_:Array = [];
         while(_loc5_--)
         {
            _loc4_ = boneDataList[_loc5_];
            _loc1_ = 0;
            _loc3_ = _loc4_;
            while(_loc3_)
            {
               _loc1_++;
               _loc3_ = getBoneData(_loc3_.parent);
            }
            _loc2_[_loc5_] = [_loc1_,_loc4_];
         }
         _loc2_.sortOn("0",16);
         _loc5_ = int(_loc2_.length);
         while(_loc5_--)
         {
            boneDataList[_loc5_] = _loc2_[_loc5_][1];
         }
      }
   }
}

