package models.managers
{
   import com.wdcgame.utils.Singleton;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import dragonBones.objects.AnimationData;
   import dragonBones.objects.ArmatureData;
   import dragonBones.objects.DataParser;
   import dragonBones.objects.DragonBonesData;
   import dragonBones.objects.SlotFrame;
   import dragonBones.objects.SlotTimeline;
   import dragonBones.textures.NativeTextureAtlas;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.utils.ByteArray;
   
   public class DragonBoneManager extends Singleton
   {
      
      private var _facs:Object = {};
      
      private var _ars:Object = {};
      
      private var _otherArmatures:Vector.<Armature> = new Vector.<Armature>();
      
      private var f13List:Array = [];
      
      private var currF13:NativeFactory;
      
      public function DragonBoneManager()
      {
         super();
      }
      
      public static function getIns() : DragonBoneManager
      {
         return Singleton.getIns(DragonBoneManager);
      }
      
      public function build13(param1:String, param2:BitmapData, param3:String, param4:String) : void
      {
         var _loc8_:Object = null;
         var _loc7_:DragonBonesData = null;
         var _loc6_:NativeTextureAtlas = null;
         var _loc5_:NativeFactory = null;
         if(!this._facs[param1])
         {
            _loc8_ = JSON.parse(param4);
            _loc7_ = DataParser.parseData(_loc8_);
            _loc6_ = new NativeTextureAtlas(param2.clone(),JSON.parse(param3));
            _loc5_ = new NativeFactory();
            _loc5_.fillBitmapSmooth = true;
            _loc5_.addSkeletonData(_loc7_);
            _loc5_.addTextureAtlas(_loc6_);
            this._facs[param1] = _loc5_;
         }
      }
      
      public function getFac(param1:String) : NativeFactory
      {
         return this._facs[param1];
      }
      
      public function build132(param1:String, param2:BitmapData, param3:*, param4:*, param5:*) : NativeFactory
      {
         var _loc8_:DragonBonesData = null;
         var _loc7_:NativeTextureAtlas = null;
         var _loc6_:NativeFactory = null;
         if(!this._facs[param1])
         {
            if(param5)
            {
               _loc8_ = param5;
               try
               {
                  reColor(_loc8_);
               }
               catch(error:Error)
               {
               }
            }
            else
            {
               _loc8_ = DataParser.parseData(param4);
            }
            _loc7_ = new NativeTextureAtlas(param2,param3);
            _loc6_ = new NativeFactory();
            _loc6_.fillBitmapSmooth = true;
            _loc6_.addSkeletonData(_loc8_);
            _loc6_.addTextureAtlas(_loc7_);
            this._facs[param1] = _loc6_;
         }
         return this._facs[param1];
      }
      
      private function reColor(param1:DragonBonesData) : void
      {
         var _loc10_:int = 0;
         var _loc3_:ArmatureData = null;
         var _loc5_:int = 0;
         var _loc4_:AnimationData = null;
         var _loc8_:int = 0;
         var _loc2_:SlotTimeline = null;
         var _loc9_:int = 0;
         var _loc7_:SlotFrame = null;
         _loc10_ = 0;
         while(_loc10_ < param1.armatureDataList.length)
         {
            _loc3_ = param1.armatureDataList[_loc10_];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.animationDataList.length)
            {
               _loc4_ = _loc3_.animationDataList[_loc5_];
               _loc8_ = 0;
               while(_loc8_ < _loc4_.slotTimelineList.length)
               {
                  _loc2_ = _loc4_.slotTimelineList[_loc8_];
                  _loc9_ = 0;
                  while(_loc9_ < _loc2_.frameList.length)
                  {
                     _loc7_ = SlotFrame(_loc2_.frameList[_loc9_]);
                     if(_loc7_.color && _loc7_.colorObj)
                     {
                        for(var _loc6_:String in _loc7_.colorObj)
                        {
                           _loc7_.color[_loc6_] = _loc7_.colorObj[_loc6_];
                        }
                     }
                     _loc9_++;
                  }
                  _loc8_++;
               }
               _loc5_++;
            }
            _loc10_++;
         }
      }
      
      public function putBuff(param1:String, param2:Armature) : void
      {
         if(!_ars[param1])
         {
            _ars[param1] = [];
         }
         _ars[param1].push(param2);
      }
      
      public function hasBuff(param1:String) : Boolean
      {
         if(!_ars[param1])
         {
            _ars[param1] = [];
         }
         if(_ars[param1].length > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getBuff(param1:String) : Armature
      {
         if(!_ars[param1])
         {
            _ars[param1] = [];
         }
         if(_ars[param1].length > 0)
         {
            return _ars[param1].shift();
         }
         var _loc2_:NativeFactory = this._facs[param1];
         return _loc2_.buildArmature("res");
      }
      
      public function getByUrlAndArmatureName(param1:String, param2:String) : Armature
      {
         if(!_ars[param1])
         {
            _ars[param1] = [];
         }
         if(_ars[param1].length > 0)
         {
            return _ars[param1].shift();
         }
         var _loc3_:NativeFactory = this._facs[param1];
         return _loc3_.buildArmature(param2);
      }
      
      public function clear(param1:Array = null) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Armature = null;
         var _loc2_:NativeFactory = null;
         var _loc5_:int = 0;
         if(!param1)
         {
            param1 = [];
         }
         for(var _loc7_:String in this._ars)
         {
            if(param1.indexOf(_loc7_) == -1)
            {
               _loc3_ = this._ars[_loc7_];
               while(_loc3_.length > 0)
               {
                  _loc4_ = _loc3_.shift();
                  _loc4_.dispose();
               }
               delete this._ars[_loc7_];
            }
         }
         for(var _loc6_:String in this._facs)
         {
            if(param1.indexOf(_loc6_) == -1)
            {
               _loc2_ = this._facs[_loc6_];
               _loc2_.dispose();
               delete this._facs[_loc6_];
            }
         }
         _loc5_ = 0;
         while(_loc5_ < this._otherArmatures.length)
         {
            this._otherArmatures[_loc5_].dispose();
            _loc5_++;
         }
         this._otherArmatures.length = 0;
      }
      
      public function addOtherArmature(param1:Armature) : void
      {
         this._otherArmatures.push(param1);
      }
      
      public function loadByUrlAndArmatureName(param1:String, param2:String) : Armature
      {
         if(!_ars[param1])
         {
            _ars[param1] = [];
         }
         if(_ars[param1].length > 0)
         {
            return _ars[param1].shift();
         }
         var _loc3_:NativeFactory = this._facs[param1];
         return _loc3_.buildArmature(param2);
      }
      
      public function build31(param1:String, param2:ByteArray, param3:Function) : void
      {
         f13List.push([param1,param2,param3]);
         hand31();
      }
      
      private function hand31() : void
      {
         var _loc1_:NativeFactory = null;
         var _loc3_:String = f13List[0][0];
         var _loc2_:ByteArray = f13List[0][1];
         if(!currF13 && !this._facs[_loc3_])
         {
            _loc1_ = new NativeFactory();
            _loc1_.parseData(_loc2_);
            _loc1_.fillBitmapSmooth = true;
            _loc1_.useBitmapDataTexture = true;
            _loc1_.addEventListener("complete",onFacComplete);
            this._facs[_loc3_] = _loc1_;
            currF13 = _loc1_;
         }
         else if(this._facs[_loc3_])
         {
            next31();
         }
      }
      
      private function next31() : void
      {
         var _loc1_:* = f13List[0][2];
         _loc1_ && _loc1_();
         currF13 = null;
         f13List.shift();
         if(f13List.length > 0)
         {
            hand31();
         }
      }
      
      protected function onFacComplete(param1:Event) : void
      {
         currF13.removeEventListener("complete",onFacComplete);
         next31();
      }
   }
}

