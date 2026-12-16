package xingdou
{
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.VoBasic;
   import modules.utils.AttributeValue;
   
   public class MazePropVO extends VoBasic
   {
      
      public var type:String;
      
      public var config:Object;
      
      public var useCount:int;
      
      public var totalCount:int;
      
      public var amount:int;
      
      private var _property:Object;
      
      private var _buff:Object;
      
      private var _random_buff:Array;
      
      private var _monster:Object;
      
      private var _description:Array;
      
      public var isRevive:Boolean;
      
      private var _swordTimeScale:Number;
      
      private var _powerMaxScale:Number;
      
      private var _addPowerScale:Number;
      
      private var _yySkill246Total:Number;
      
      private var _yySkill8:int;
      
      public function MazePropVO()
      {
         super();
      }
      
      public function get yySkill8() : int
      {
         return _yySkill8;
      }
      
      public function get powerMaxScale() : Number
      {
         return _powerMaxScale;
      }
      
      public function get addPowerScale() : Number
      {
         return _addPowerScale;
      }
      
      public function get swordTimeScale() : Number
      {
         return _swordTimeScale;
      }
      
      public function get yySkill246Total() : Number
      {
         return _yySkill246Total;
      }
      
      public function get description() : Array
      {
         return _description;
      }
      
      public function get property() : Object
      {
         return _property;
      }
      
      public function get monster() : Object
      {
         return this._monster;
      }
      
      public function get buffs() : Vector.<BuffConfigVO>
      {
         var _loc3_:BuffConfigVO = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<BuffConfigVO> = new Vector.<BuffConfigVO>();
         for each(var _loc1_:Number in this._buff)
         {
            _loc3_ = BuffManager.getIns().getBuffConfigById(_loc1_);
            _loc2_.push(_loc3_);
         }
         if(this._random_buff)
         {
            _loc4_ = 0;
            while(_loc4_ < this._random_buff.length)
            {
               _loc2_.push(this._random_buff[_loc4_]);
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function UpdateProperty() : void
      {
         var _loc25_:int = 0;
         var _loc10_:Array = null;
         var _loc27_:Array = null;
         var _loc29_:Array = null;
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc32_:int = 0;
         var _loc26_:int = 0;
         var _loc31_:int = 0;
         var _loc12_:* = undefined;
         _loc31_ = 0;
         var _loc15_:BuffConfigVO = null;
         _loc31_ = 0;
         var _loc17_:Array = null;
         _loc15_ = null;
         var _loc1_:int = 0;
         _loc15_ = null;
         var _loc16_:Object = null;
         _loc16_ = null;
         this._property = {};
         this._buff = {};
         this._random_buff = [];
         this._monster = {};
         _description = [];
         _yySkill8 = 0;
         var _loc23_:String = this.config.effect;
         var _loc6_:String = this.config.dataType;
         var _loc21_:String = this.config.numberType;
         var _loc2_:String = this.config.number;
         var _loc30_:String = this.config.addnumber;
         var _loc9_:String = this.config.randomnumber || _loc30_;
         var _loc7_:String = ";";
         var _loc5_:String = ",";
         if(!_loc23_)
         {
            return;
         }
         var _loc11_:Array = _loc23_.split(_loc7_);
         if(_loc11_[0] == "Revive")
         {
            this.isRevive = true;
            this._description[0] = {"des":this.config.text};
            return;
         }
         var _loc4_:Array = _loc6_.split(_loc7_);
         var _loc20_:Array = _loc21_.split(_loc7_);
         var _loc13_:Array = _loc2_.split(_loc7_);
         var _loc18_:Array = _loc30_.split(_loc7_);
         var _loc14_:Array = _loc9_.split(_loc7_);
         var _loc19_:Boolean = false;
         _loc19_ = _loc11_.indexOf("Monster") > -1;
         _loc25_ = 0;
         while(_loc25_ < _loc11_.length)
         {
            _loc10_ = _loc4_[_loc25_].split(_loc5_);
            _loc27_ = _loc13_[_loc25_].split(_loc5_);
            _loc29_ = _loc20_[_loc25_].split(_loc5_);
            _loc3_ = _loc18_[_loc25_].split(_loc5_);
            _loc8_ = _loc14_[_loc25_].split(_loc5_);
            _loc32_ = 0;
            while(_loc32_ < _loc10_.length)
            {
               _loc26_ = int(_loc29_[_loc32_]);
               if(_loc11_[_loc25_] == "Role")
               {
                  if(_property.hasOwnProperty(_loc10_[_loc32_]) == false)
                  {
                     _property[_loc10_[_loc32_]] = {
                        "percent":false,
                        "value":0
                     };
                  }
                  if(_loc26_ != 2)
                  {
                     _property[_loc10_[_loc32_]].percent = true;
                  }
                  _property[_loc10_[_loc32_]].value += Number(_loc27_[_loc32_]);
                  _loc31_ = this.amount - 1;
                  while(_loc31_ > 0)
                  {
                     if(_loc26_ == 2)
                     {
                     }
                     _property[_loc10_[_loc32_]].value += Number(_loc3_[_loc32_]);
                     _loc31_--;
                  }
                  _loc12_ = _property[_loc10_[_loc32_]].value;
                  if(_loc29_[_loc32_] == 1)
                  {
                     _loc12_ = Math.round(_loc12_ * 100) + "%";
                  }
                  if(!_loc19_)
                  {
                     _description.push({
                        "des":AttributeValue.attributeToName(_loc10_[_loc32_]) + "：" + _loc12_,
                        "value":_property[_loc10_[_loc32_]],
                        "type":_loc29_[_loc32_]
                     });
                  }
               }
               else if(_loc11_[_loc25_] == "Buff")
               {
                  if(_buff.hasOwnProperty(_loc10_[_loc32_]) == false)
                  {
                     _buff[_loc10_[_loc32_]] = 0;
                  }
                  if(_loc26_ == 2)
                  {
                     var _loc33_:* = _loc10_[_loc32_];
                     var _loc34_:* = _buff[_loc33_] + Number(_loc27_[_loc32_]);
                     _buff[_loc33_] = _loc34_;
                  }
                  _loc31_ = this.amount - 1;
                  while(_loc31_ > 0)
                  {
                     if(_loc26_ == 2)
                     {
                        _loc34_ = _loc10_[_loc32_];
                        _loc33_ = _buff[_loc34_] + Number(_loc3_[_loc32_]);
                        _buff[_loc34_] = _loc33_;
                     }
                     _loc31_--;
                  }
                  _loc15_ = BuffManager.getIns().getBuffConfigById(_buff[_loc10_[_loc32_]]);
                  this.buffs;
                  if(!_loc19_)
                  {
                     _description.push({"des":_loc15_.describe});
                  }
               }
               else if(_loc11_[_loc25_] == "Buffs")
               {
                  if(_buff.hasOwnProperty(_loc10_[_loc32_]) == false)
                  {
                     _buff[_loc10_[_loc32_]] = 0;
                  }
                  if(_loc26_ == 2)
                  {
                     _loc33_ = _loc10_[_loc32_];
                     _loc34_ = _buff[_loc33_] + Number(_loc27_[_loc32_]);
                     _buff[_loc33_] = _loc34_;
                  }
                  _loc31_ = this.amount - 1;
                  while(_loc31_ > 0)
                  {
                     if(_loc26_ == 2)
                     {
                        _loc34_ = _loc10_[_loc32_];
                        _loc33_ = _buff[_loc34_] + Number(_loc3_[_loc32_]);
                        _buff[_loc34_] = _loc33_;
                     }
                     _loc31_--;
                  }
                  _loc17_ = [];
                  for each(var _loc28_:Number in this._buff)
                  {
                     _loc15_ = BuffManager.getIns().getBuffConfigById(_loc28_);
                     _loc17_.push(_loc15_);
                  }
                  _loc1_ = int(_loc8_[_loc32_]);
                  _loc17_ = ArrayUtils.randArray(_loc17_);
                  _loc17_.length = _loc1_;
                  this._random_buff = _loc17_;
                  _loc15_ = BuffManager.getIns().getBuffConfigById(_buff[_loc10_[_loc32_]]);
                  if(!_loc19_)
                  {
                     _description.push({"des":_loc15_.describe});
                  }
               }
               else if(_loc11_[_loc25_] == "Monster")
               {
                  if(this._monster.hasOwnProperty(_loc10_[_loc32_]) == false)
                  {
                     this._monster[_loc10_[_loc32_]] = 0;
                  }
                  if(_loc26_ == 2)
                  {
                     this._monster[_loc10_[_loc32_]] = Number(_loc27_[_loc32_]);
                  }
                  _description.length = 0;
                  _description.push({"des":this.config.text});
               }
               else if(_loc11_[_loc25_] == "SwordTimeScale")
               {
                  if(_loc26_ == 2)
                  {
                     _swordTimeScale = Number(_loc27_[_loc32_]);
                  }
               }
               else if(_loc11_[_loc25_] == "PowerMaxScale")
               {
                  if(_loc26_ == 2)
                  {
                     _powerMaxScale = Number(_loc27_[_loc32_]);
                  }
                  _description.length = 0;
                  _description.push({"des":this.config.text});
               }
               else if(_loc11_[_loc25_] == "AddPowerScale")
               {
                  if(_loc26_ == 2)
                  {
                     _addPowerScale = Number(_loc27_[_loc32_]);
                  }
                  _description.length = 0;
                  _description.push({"des":this.config.text});
               }
               else if(_loc11_[_loc25_] == "YySkill246Total")
               {
                  if(_loc26_ == 2)
                  {
                     _yySkill246Total = Number(_loc27_[_loc32_]);
                  }
                  _description.length = 0;
                  _description.push({"des":this.config.text});
               }
               else if(_loc11_[_loc25_] == "YySkill8")
               {
                  _yySkill8 = Number(_loc27_[_loc32_]);
                  _description.length = 0;
                  _description.push({"des":this.config.text});
               }
               _loc32_++;
            }
            _loc25_++;
         }
         this._property;
         SimpleTextLog.getIns().log2(">>>>>>>>>>");
         for(var _loc22_:String in _property)
         {
            SimpleTextLog.getIns().log2("加属性___________" + _loc22_);
            _loc16_ = _property[_loc22_];
            for(var _loc24_:String in _loc16_)
            {
               SimpleTextLog.getIns().log2(_loc24_ + "=" + _loc16_[_loc24_]);
            }
         }
         for(_loc22_ in _buff)
         {
            SimpleTextLog.getIns().log2("加buff___________" + _loc22_);
            _loc16_ = _buff[_loc22_];
            SimpleTextLog.getIns().log2(_loc22_ + "=" + _loc16_);
         }
         SimpleTextLog.getIns().log2("<<<<<<<<<<<<<<");
         updateDes();
      }
      
      private function updateDes() : void
      {
         for(var _loc1_:String in this._property)
         {
         }
      }
   }
}

