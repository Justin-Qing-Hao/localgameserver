package models
{
   import models.configs.CommonConfig;
   
   public class CheatVO
   {
      
      public var id:int;
      
      public var attrs:Object;
      
      public var buffs:Array;
      
      public var custom:Object;
      
      public var onAttackedBuffs:Array;
      
      public var SecretObj:Object;
      
      private var skillLv:int;
      
      public function CheatVO()
      {
         super();
         attrs = {};
         buffs = [];
      }
      
      public function build(param1:Object, param2:int, param3:int) : void
      {
         var _loc9_:Array = null;
         var _loc4_:Number = NaN;
         var _loc10_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc12_:int = 0;
         _loc10_ = null;
         _loc7_ = 0;
         _loc8_ = NaN;
         var _loc13_:Array = null;
         var _loc5_:int = 0;
         _loc10_ = null;
         _loc7_ = 0;
         _loc8_ = NaN;
         this.id = param1.id;
         var _loc6_:String = param1.skillAttrT;
         if(_loc6_)
         {
            _loc9_ = String(param1.skillAttrV).split(";");
            if(param2 >= _loc9_.length)
            {
               param2 = _loc9_.length - 1;
            }
            _loc4_ = Number(_loc9_[param2]);
            if(isNaN(this.attrs[_loc6_]))
            {
               this.attrs[_loc6_] = 0;
            }
            var _loc14_:String = _loc6_;
            var _loc15_:Number = this.attrs[_loc14_] + _loc4_;
            this.attrs[_loc14_] = _loc15_;
         }
         var _loc11_:String = param1.custom;
         if(_loc11_ && _loc11_ != "")
         {
            _loc10_ = JSON.parse(_loc11_);
            _loc10_ = _loc10_.s;
            this.custom = _loc10_;
            if(_loc10_.type == 1 || _loc10_.type == 2)
            {
               if(_loc10_.buffIds)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc10_.buffIds.length)
                  {
                     if(_loc10_.buffLevInterval[_loc7_] == 1)
                     {
                        _loc12_ = param3;
                        if(_loc12_ >= CommonConfig.maxSkillLevel)
                        {
                           _loc12_ = CommonConfig.maxSkillLevel;
                        }
                        _loc8_ = _loc10_.buffIds[_loc7_] * 100 + int((_loc12_ - 1) / _loc10_.buffLevInterval[_loc7_]) + 1;
                     }
                     else
                     {
                        _loc8_ = _loc10_.buffIds[_loc7_] * 100 + 1;
                     }
                     this.buffs.push(_loc8_);
                     _loc7_++;
                  }
               }
            }
            if(this.custom.onAttacked)
            {
               if(this.custom.onAttacked.buffIds)
               {
                  this.onAttackedBuffs = [];
                  _loc10_ = this.custom.onAttacked;
                  _loc7_ = 0;
                  while(_loc7_ < _loc10_.buffIds.length)
                  {
                     if(_loc10_.buffLevInterval[_loc7_] == 1)
                     {
                        _loc8_ = _loc10_.buffIds[_loc7_] * 100 + int((param3 - 1) / _loc10_.buffLevInterval[_loc7_]) + 1;
                     }
                     else
                     {
                        _loc8_ = _loc10_.buffIds[_loc7_] * 100 + 1;
                     }
                     this.onAttackedBuffs.push(_loc8_);
                     _loc7_++;
                  }
               }
               if(this.custom.onAttacked.hasOwnProperty("length"))
               {
                  _loc13_ = this.custom.onAttacked;
                  if(!this.onAttackedBuffs)
                  {
                     this.onAttackedBuffs = [];
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc13_.length)
                  {
                     _loc10_ = _loc13_[_loc5_];
                     _loc7_ = 0;
                     while(_loc7_ < _loc10_.buffIds.length)
                     {
                        if(_loc10_.buffLevInterval[_loc7_] == 1)
                        {
                           _loc8_ = _loc10_.buffIds[_loc7_] * 100 + int((param3 - 1) / _loc10_.buffLevInterval[_loc7_]) + 1;
                        }
                        else
                        {
                           _loc8_ = _loc10_.buffIds[_loc7_] * 100 + 1;
                        }
                        this.onAttackedBuffs.push(_loc8_);
                        _loc7_++;
                     }
                     _loc5_++;
                  }
               }
            }
         }
      }
      
      public function buildChild(param1:Object, param2:int, param3:int) : void
      {
         var _loc5_:Array = null;
         var _loc6_:Number = NaN;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc4_:Number = NaN;
         var _loc10_:String = param1.skillAttrT;
         if(_loc10_)
         {
            _loc5_ = String(param1.skillAttrV).split(";");
            if(param2 >= _loc5_.length)
            {
               param2 = _loc5_.length - 1;
            }
            _loc6_ = Number(_loc5_[param2]);
            if(isNaN(this.attrs[_loc10_]))
            {
               this.attrs[_loc10_] = 0;
            }
            var _loc11_:String = _loc10_;
            var _loc12_:Number = this.attrs[_loc11_] + _loc6_;
            this.attrs[_loc11_] = _loc12_;
         }
         var _loc9_:String = param1.custom;
         if(_loc9_ && _loc9_ != "")
         {
            _loc7_ = JSON.parse(_loc9_);
            _loc7_ = _loc7_.s.childSkills;
            if(!_loc7_)
            {
               return;
            }
            this.custom = _loc7_;
            if(this.custom is Array)
            {
               this.skillLv = param3;
            }
            else
            {
               _loc8_ = 0;
               while(_loc8_ < _loc7_.buffIds.length)
               {
                  if(_loc7_.buffLevInterval[_loc8_] == 1)
                  {
                     _loc4_ = _loc7_.buffIds[_loc8_] * 100 + int((param3 - 1) / _loc7_.buffLevInterval[_loc8_]) + 1;
                  }
                  else
                  {
                     _loc4_ = _loc7_.buffIds[_loc8_] * 100 + 1;
                  }
                  this.buffs.push(_loc4_);
                  _loc8_++;
               }
            }
         }
      }
      
      public function buildChildArr(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Number = NaN;
         this.buffs.length = 0;
         var _loc3_:Object = param1;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.buffIds.length)
         {
            if(_loc3_.buffLevInterval[_loc4_] == 1)
            {
               _loc2_ = _loc3_.buffIds[_loc4_] * 100 + int((this.skillLv - 1) / _loc3_.buffLevInterval[_loc4_]) + 1;
            }
            else
            {
               _loc2_ = _loc3_.buffIds[_loc4_] * 100 + 1;
            }
            this.buffs.push(_loc2_);
            _loc4_++;
         }
      }
   }
}

