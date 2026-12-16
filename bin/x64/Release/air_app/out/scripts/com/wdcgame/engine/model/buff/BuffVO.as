package com.wdcgame.engine.model.buff
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.display.DisplayObject;
   
   public class BuffVO extends VoBasic implements IAnimatable
   {
      
      public static var _ID:int = 1;
      
      public var Deleted:Boolean;
      
      public var id:int;
      
      public var type:int;
      
      public var attributeName:String;
      
      public var addAttributeValue:Array;
      
      public var interval:Number;
      
      public var nowTime:Number;
      
      public var totalTime:Number;
      
      public var isForever:Boolean;
      
      public var value:*;
      
      public var receiveEntity:IBuff;
      
      public var sendEntity:IBuff;
      
      public var replaceRule:int = 1;
      
      public var config:BuffConfigVO;
      
      public var _displays:Vector.<DisplayObject> = new Vector.<DisplayObject>();
      
      public var parent:BuffVO;
      
      public var childrens:Vector.<BuffVO>;
      
      public var currentTime:Number = 0;
      
      public var value2:Number;
      
      public var attPos:Vector2D;
      
      public var icon:String;
      
      public var sceneBuffId:int;
      
      private var _tempTime:Number = 0;
      
      public var param:Object;
      
      public var data:Object;
      
      private var _playeff:String;
      
      public var otherData:Object;
      
      public var values:Array;
      
      public var boom:Boolean;
      
      public var full:Boolean;
      
      public var childrenNum:int;
      
      public function BuffVO()
      {
         super();
         id = ++_ID;
      }
      
      public function buildFromConfigVo(param1:BuffConfigVO) : void
      {
         this.type = param1.type;
         this.interval = param1.interval;
         this.nowTime = 0;
         this.totalTime = param1.totalTime;
         this.replaceRule = param1.replaceRule;
         this.addAttributeValue = param1.addAttributeValue;
         this.attributeName = param1.attributeName;
         this.config = param1;
      }
      
      public function AddDisplay(param1:DisplayObject) : void
      {
         _displays.push(param1);
      }
      
      public function VisibleDisplay(param1:Boolean) : void
      {
         for each(var _loc2_:DisplayObject in _displays)
         {
            _loc2_.visible = param1;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         if(Deleted)
         {
            return;
         }
         if(this.replaceRule == 5)
         {
            this.nowTime += param1;
            this.currentTime += param1;
            this.totalTime -= param1;
            if(this.nowTime >= this.interval)
            {
               this.nowTime -= this.interval;
               if(this.interval == 0 && this.config.totalTime > 0)
               {
                  this.interval = this.totalTime * 2;
               }
               if(this.receiveEntity)
               {
                  this.receiveEntity.updateBuffVo(this);
               }
            }
            _tempTime += param1;
            if(_tempTime >= 1)
            {
               _tempTime -= 1;
            }
            if(this.totalTime <= 0)
            {
               this.Deleted = true;
            }
         }
         else
         {
            if((this.replaceRule == 8 || this.replaceRule == 81) && this.childrens && this.childrens.length > 0)
            {
               updateChildren(param1);
            }
            this.nowTime += param1;
            this.currentTime += param1;
            if(this.nowTime >= this.interval)
            {
               this.nowTime -= this.interval;
               this.totalTime -= this.interval;
               if(this.interval == 0 && this.config.totalTime > 0)
               {
                  this.interval = this.totalTime * 2;
               }
               if(this.receiveEntity)
               {
                  _loc3_ = [230018,230019,190052,190053,804510];
                  _loc2_ = int(String(this.config.id).slice(0,6));
                  if(_loc3_.indexOf(_loc2_) > -1)
                  {
                     this.receiveEntity.updateStackBuff(this);
                  }
                  this.receiveEntity.updateBuffVo(this);
               }
            }
            if(this.nowTime >= this.totalTime)
            {
               this.Deleted = true;
            }
         }
      }
      
      private function updateChildren(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BuffVO = null;
         _loc4_ = 0;
         _loc2_ = null;
         var _loc3_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < childrens.length)
         {
            _loc2_ = childrens[_loc4_];
            if(_loc2_)
            {
               _loc2_.nowTime += param1;
               if(_loc2_.nowTime >= _loc2_.totalTime)
               {
                  _loc2_.Deleted = true;
                  _loc3_ = _loc4_;
               }
            }
            _loc4_++;
         }
         _loc4_ = childrens.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = childrens[_loc4_];
            if(_loc2_.Deleted)
            {
               childrens.splice(_loc4_,1);
               if(this.receiveEntity)
               {
                  this.receiveEntity.updateStackBuff(this);
                  this.receiveEntity.updateBuffVo(this);
               }
            }
            _loc4_--;
         }
      }
      
      public function clone() : BuffVO
      {
         var _loc1_:BuffVO = new BuffVO();
         _loc1_.Deleted = false;
         _loc1_.type = this.type;
         _loc1_.attributeName = _loc1_.attributeName;
         _loc1_.addAttributeValue = this.addAttributeValue.concat();
         _loc1_.interval = this.config.interval;
         _loc1_.nowTime = this.nowTime;
         _loc1_.totalTime = this.totalTime;
         _loc1_.value = this.value;
         _loc1_.replaceRule = this.replaceRule;
         _loc1_.config = this.config;
         return _loc1_;
      }
      
      public function Destroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:IDelete = null;
         var _loc2_:BuffVO = null;
         var _loc3_:int = 0;
         if(this.receiveEntity)
         {
            this.receiveEntity.delBuffVo(this);
         }
         this.receiveEntity = null;
         if(this._displays && this._displays.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this._displays.length)
            {
               _loc1_ = this._displays[_loc4_] as IDelete;
               if(_loc1_ is BuffEffectEntity && this._playeff)
               {
                  BuffEffectEntity(_loc1_).PlayEff(this._playeff);
               }
               else
               {
                  _loc1_.Destroy();
               }
               _loc4_++;
            }
         }
         this.Deleted = true;
         if(this.childrens)
         {
            _loc3_ = 0;
            while(_loc3_ < this.childrens.length)
            {
               _loc2_ = this.childrens[_loc3_];
               if(_loc2_)
               {
                  _loc2_.Destroy();
               }
               _loc3_++;
            }
            this.childrenNum = this.childrens.length;
            this.childrens = null;
         }
      }
      
      public function flagDelete() : void
      {
         this.nowTime = this.totalTime;
      }
      
      public function flagDeleteAndPlayEff(param1:String) : void
      {
         this.nowTime = this.totalTime;
         this._playeff = param1;
      }
      
      public function canAddChildren() : Boolean
      {
         if(!childrens)
         {
            childrens = new Vector.<BuffVO>();
         }
         if(config.stackMax > 0 && childrens.length + 1 >= config.stackMax && config.stackReplace == 0)
         {
            return false;
         }
         return true;
      }
      
      public function addChildren(param1:BuffVO, param2:Number = 2) : void
      {
         if(!childrens)
         {
            childrens = new Vector.<BuffVO>();
         }
         if(config.stackMax > 0 && childrens.length >= config.stackMax && config.stackReplace == 0)
         {
            return;
         }
         childrens.push(param1);
         if(config.stackReplace == 1 && childrens.length >= config.stackMax)
         {
            childrens.shift();
         }
         param1.totalTime *= param2;
         param1.parent = this;
         this.childrenNum = this.childrens.length;
      }
      
      public function removeChildren(param1:Number, param2:int) : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc3_:Boolean = false;
         if(!childrens)
         {
            childrens = new Vector.<BuffVO>();
         }
         if(childrens.length > 0)
         {
            while(param2 > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < childrens.length)
               {
                  _loc4_ = childrens[_loc5_];
                  if(_loc4_.config.id == param1)
                  {
                     childrens.splice(_loc5_,1);
                     _loc4_.Destroy();
                     _loc3_ = true;
                     break;
                  }
                  _loc5_++;
               }
               param2--;
            }
         }
         return _loc3_;
      }
      
      public function get attributeV11() : Number
      {
         var _loc2_:int = 0;
         var _loc1_:Number = this.config.attributeV1;
         if(this.childrens)
         {
            _loc2_ = 0;
            _loc1_ = 0;
            while(_loc2_ < this.childrens.length)
            {
               if(this.childrens[_loc2_].type == this.type)
               {
                  _loc1_ += this.childrens[_loc2_].config.attributeV1;
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      public function get attributeV1() : Number
      {
         var _loc4_:int = 0;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:Number = this.config.attributeV1;
         if(this.childrens)
         {
            _loc4_ = 0;
            _loc2_ = 0;
            _loc1_ = 1;
            _loc3_ = 1;
            while(_loc4_ < this.childrens.length)
            {
               if(this.childrens[_loc4_].type == this.type)
               {
                  _loc1_ *= this.childrens[_loc4_].config.attributeV1;
                  _loc3_ += this.childrens[_loc4_].config.attributeV2;
               }
               _loc4_++;
            }
            _loc1_ *= this.config.attributeV1;
            _loc3_ += this.config.attributeV2;
            _loc2_ = _loc1_ * _loc3_;
         }
         return _loc2_;
      }
      
      public function get attributeV2() : Number
      {
         return this.config.attributeV2;
      }
      
      public function get attributeV3() : Number
      {
         return this.config.attributeV3;
      }
      
      public function get attributeVs() : Array
      {
         return this.config.attributeVs;
      }
      
      public function Rest() : void
      {
         this.nowTime = 0;
      }
      
      public function Rest2() : void
      {
         this.nowTime = 0;
      }
      
      public function RestTotalTime() : void
      {
         this.totalTime = this.config.totalTime;
      }
      
      public function getAddAttributeV1_3(param1:Number) : Number
      {
         var _loc5_:int = 0;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = this.config.attributeV1;
         if(this.childrens)
         {
            _loc5_ = 0;
            _loc3_ = 0;
            _loc2_ = 0;
            _loc4_ = 0;
            _loc2_ += _loc3_;
            _loc4_ += this.config.attributeV3;
            while(_loc5_ < this.childrens.length)
            {
               if(this.childrens[_loc5_].type == this.type)
               {
                  _loc2_ += this.childrens[_loc5_].config.attributeV1;
                  _loc4_ += this.childrens[_loc5_].config.attributeV3;
               }
               _loc5_++;
            }
            _loc3_ = _loc2_ * param1 + _loc4_;
         }
         return _loc3_;
      }
      
      public function getAddAttributeV1() : Number
      {
         var _loc3_:int = 0;
         var _loc2_:Number = this.config.attributeV1;
         var _loc1_:Number = _loc2_;
         if(this.childrens)
         {
            _loc3_ = 0;
            _loc1_ = _loc2_;
            while(_loc3_ < this.childrens.length)
            {
               if(this.childrens[_loc3_].type == this.type)
               {
                  _loc1_ += this.childrens[_loc3_].config.attributeV1;
               }
               _loc3_++;
            }
         }
         return MathUtils.decimal(_loc1_,2);
      }
      
      public function getAddAttributeV2() : Number
      {
         var _loc3_:int = 0;
         var _loc2_:Number = this.config.attributeV2;
         var _loc1_:Number = _loc2_;
         if(this.childrens)
         {
            _loc3_ = 0;
            _loc1_ = _loc2_;
            while(_loc3_ < this.childrens.length)
            {
               if(this.childrens[_loc3_].type == this.type)
               {
                  _loc1_ += this.childrens[_loc3_].config.attributeV2;
               }
               _loc3_++;
            }
         }
         return MathUtils.decimal(_loc1_,2);
      }
      
      public function getAddAttributeV1_2(param1:Number) : Number
      {
         var _loc5_:int = 0;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = this.config.attributeV1;
         if(this.childrens)
         {
            _loc5_ = 0;
            _loc3_ = 0;
            _loc2_ = 0;
            _loc4_ = 0;
            _loc2_ += _loc3_;
            _loc4_ += this.config.attributeV3;
            while(_loc5_ < this.childrens.length)
            {
               if(this.childrens[_loc5_].type == this.type)
               {
                  _loc2_ += this.childrens[_loc5_].config.attributeV1;
                  _loc4_ += this.childrens[_loc5_].config.attributeV2;
               }
               _loc5_++;
            }
            _loc3_ = _loc2_ * param1 + _loc4_;
         }
         return _loc3_;
      }
      
      public function getAddAttributeV1_32(param1:Number) : Number
      {
         var _loc5_:int = 0;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = this.config.attributeV1;
         if(this.childrens)
         {
            _loc5_ = 0;
            _loc2_ = 0;
            _loc4_ = 0;
            _loc2_ += _loc3_;
            _loc4_ += this.config.attributeV3;
            while(_loc5_ < this.childrens.length)
            {
               if(this.childrens[_loc5_].type == this.type)
               {
                  _loc2_ += this.childrens[_loc5_].config.attributeV1;
                  _loc4_ += this.childrens[_loc5_].config.attributeV3;
               }
               _loc5_++;
            }
            _loc3_ = _loc2_ * param1 + _loc4_;
         }
         return _loc3_;
      }
      
      override public function toString() : String
      {
         var _loc1_:String = this.id + "";
         if(this.config)
         {
            _loc1_ += "_" + this.config.name;
         }
         return _loc1_;
      }
      
      public function get isDeleteStackAfterTrigger() : Boolean
      {
         if(config && config.param)
         {
            return config.param.isDeleteStackAfterTrigger == true;
         }
         return false;
      }
      
      public function removeStack() : void
      {
         if(this.childrens && this.childrens.length > 0)
         {
            BuffManager.getIns().delBuff(this.childrens[0]);
         }
         else
         {
            BuffManager.getIns().delBuff(this);
         }
      }
      
      public function addOtherBuffOnRemoveStack() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(config && config.param)
         {
            _loc1_ = config.param.addOtherBuffOnRemoveStack || [];
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               BuffManager.getIns().createBuffs(_loc1_[_loc2_],this.receiveEntity,this.receiveEntity);
               _loc2_++;
            }
            SimpleTextLog.getIns().log2("addOtherBuffOnRemoveStack",_loc1_);
         }
      }
   }
}

