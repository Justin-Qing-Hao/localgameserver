package modules.utils
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import models.managers.DateModelManager;
   import models.vo.module.EquInjectVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquExtractVo;
   import modules.abc.AttrManager;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.ItemType;
   
   public class AttributeValue
   {
      
      public function AttributeValue()
      {
         super();
      }
      
      public static function getNameValues(param1:ItemVo) : Array
      {
         var _loc7_:Object = null;
         var _loc4_:String = null;
         var _loc6_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:String = null;
         var _loc9_:String = null;
         var _loc8_:Array = [];
         var _loc3_:IIterator = AttrManager.iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc4_ = String(_loc3_.next());
            _loc6_ = Math.round(param1[_loc4_]);
            _loc2_ = param1.getLevelAdd(_loc4_);
            if(_loc6_ != 0)
            {
               _loc5_ = AttrManager.attributeToName(_loc4_);
               _loc9_ = _loc6_.toString();
               if(param1.level > 0 && _loc2_ != 0)
               {
                  _loc9_ = _loc6_ + "+(" + _loc2_ + ")";
               }
               if(ItemType.getTypeById(param1.id) == "amulet")
               {
                  _loc9_ = String(_loc6_);
               }
               if(ItemPart.isRoleFashionByPart(param1.part))
               {
                  if(param1.getBaoZhuLevel() > 0)
                  {
                     if(param1.getBaozhu(_loc6_ + _loc2_) != 0)
                     {
                        _loc9_ += "+(" + param1.getBaozhu(_loc6_ + _loc2_) + ")";
                     }
                  }
               }
               _loc7_ = {
                  "name":_loc5_,
                  "num":_loc9_,
                  "sign":": ",
                  "attrName":_loc4_
               };
               _loc8_.push(_loc7_);
            }
         }
         return _loc8_;
      }
      
      public static function getNameValuesRange(param1:ItemVo) : Array
      {
         var _loc8_:Object = null;
         var _loc5_:String = null;
         var _loc7_:String = null;
         var _loc2_:Number = NaN;
         var _loc6_:String = null;
         var _loc10_:String = null;
         var _loc9_:Array = [];
         var _loc3_:IIterator = AttrManager.iterator;
         _loc3_.reset();
         var _loc4_:Object = ItemVoManager.getIns().getConfigVoById(param1.id);
         while(_loc3_.hasNext())
         {
            _loc5_ = String(_loc3_.next());
            if(_loc4_.hasOwnProperty(_loc5_))
            {
               _loc7_ = _loc4_[_loc5_];
               _loc2_ = param1.getLevelAdd(_loc5_);
               if(_loc7_ != null && _loc7_ != "0")
               {
                  _loc7_ = getConfigAttributeNoBracket(_loc4_,_loc5_);
                  _loc6_ = AttrManager.attributeToName(_loc5_);
                  _loc10_ = _loc7_.toString();
                  if(param1.level > 0 && _loc2_ != 0)
                  {
                     _loc10_ = _loc7_ + "+(" + _loc2_ + ")";
                  }
                  if(ItemType.getTypeById(param1.id) == "amulet")
                  {
                     _loc10_ = _loc7_ + _loc2_;
                  }
                  _loc8_ = {
                     "name":_loc6_,
                     "num":_loc10_,
                     "sign":": "
                  };
                  _loc9_.push(_loc8_);
               }
            }
         }
         return _loc9_;
      }
      
      public static function getNameResetValues(param1:ItemVo) : Array
      {
         return null;
      }
      
      private static function setColor(param1:Array, param2:uint) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_].color = param2;
            _loc3_++;
         }
      }
      
      public static function getFashionTime(param1:Number, param2:Number) : Object
      {
         var _loc3_:String = null;
         var _loc4_:Object = {
            "name":"剩余时间:",
            "num":""
         };
         if(param2 == -1)
         {
            _loc4_.name = "永久";
            _loc4_.color = 0;
         }
         else
         {
            _loc3_ = DateModelManager.getIns().getTimeString(param2);
            if(param2 < param1)
            {
               _loc4_.name = "已经过期";
               _loc4_.color = 16711680;
            }
            else
            {
               _loc4_.color = 0;
               _loc4_.num = _loc3_;
            }
         }
         return _loc4_;
      }
      
      public static function attributeToName(param1:String) : String
      {
         return AttrManager.attributeToName(param1);
      }
      
      public static function getConfigAttributeArray(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:Array = [];
         for(var _loc5_:String in param1)
         {
            if(AttrManager.attributeToName(_loc5_) != "")
            {
               _loc3_ = param1[_loc5_];
               if(_loc3_ != null && int(_loc3_) != 0)
               {
                  _loc6_ = _loc3_.split(";");
                  if(_loc6_.length == 2)
                  {
                     _loc2_ = Number(_loc6_[0]);
                     _loc4_ = Number(_loc6_[1]);
                     if(_loc2_ == _loc4_)
                     {
                        _loc3_ = "（" + _loc2_ + "）";
                     }
                     else
                     {
                        _loc3_ = "（" + _loc2_ + "~" + _loc4_ + "）";
                     }
                  }
                  _loc7_.push({
                     "name":attributeToName(_loc5_),
                     "value":_loc3_,
                     "attrName":_loc5_
                  });
               }
            }
         }
         return _loc7_;
      }
      
      public static function getConfigAttribute(param1:Object, param2:String, param3:String = "") : String
      {
         var _loc4_:String = null;
         var _loc6_:String = null;
         var _loc5_:String = param1[param2];
         var _loc7_:Array = _loc5_.split(";");
         if(_loc7_.length == 2)
         {
            _loc4_ = _loc7_[0];
            _loc6_ = _loc7_[1];
            _loc6_ = param3 == "" ? _loc6_ : param3;
            if(_loc4_ == _loc6_)
            {
               _loc5_ = "（" + _loc4_ + "）";
            }
            else
            {
               _loc5_ = "（" + _loc4_ + "~" + _loc6_ + "）";
            }
         }
         return _loc5_;
      }
      
      public static function getConfigAttributeNoBracket(param1:Object, param2:String) : String
      {
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc4_:String = param1[param2];
         var _loc6_:Array = _loc4_.split(";");
         if(_loc6_.length == 2)
         {
            _loc3_ = Number(_loc6_[0]);
            _loc5_ = Number(_loc6_[1]);
            if(_loc3_ == _loc5_)
            {
               _loc4_ = "" + _loc3_;
            }
            else
            {
               _loc4_ = _loc3_ + "~" + _loc5_;
            }
         }
         return _loc4_;
      }
      
      public static function getPropVoConfigValues(param1:int) : Array
      {
         var _loc6_:Object = null;
         var _loc8_:String = null;
         var _loc3_:PropVo = ItemVoManager.getIns().getConfigVoById(param1) as PropVo;
         var _loc7_:Array = [];
         var _loc2_:IIterator = AttrManager.iterator;
         _loc2_.reset();
         var _loc4_:String = _loc3_.attributeV1;
         var _loc5_:String = AttrManager.attributeToName(_loc4_);
         if(_loc5_ != "")
         {
            _loc8_ = _loc3_["attributeV2"];
            _loc6_ = {
               "name":_loc5_,
               "num":_loc8_,
               "sign":": ",
               "attributeName":_loc4_
            };
            _loc7_.push(_loc6_);
         }
         return _loc7_;
      }
      
      public static function getFeatherVoConfigValues(param1:EquipmentVo) : Array
      {
         var _loc6_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc8_:String = null;
         var _loc7_:Array = [];
         var _loc2_:IIterator = AttrManager.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc3_ = String(_loc2_.next());
            _loc4_ = AttrManager.attributeToName(_loc3_);
            if(_loc4_ != "" && param1.hasOwnProperty(_loc3_))
            {
               _loc5_ = param1[_loc3_];
               if(_loc5_ != null && _loc5_ != "-1")
               {
                  _loc8_ = _loc5_.replace(";","~");
                  _loc6_ = {
                     "name":_loc4_,
                     "num":_loc8_,
                     "sign":": ",
                     "attributeName":_loc3_
                  };
                  _loc7_.push(_loc6_);
               }
            }
         }
         return _loc7_;
      }
      
      public static function getItemVoValues(param1:ItemVo) : Array
      {
         var _loc7_:Object = null;
         var _loc4_:String = null;
         var _loc6_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:String = null;
         var _loc8_:Array = [];
         var _loc3_:IIterator = AttrManager.iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc4_ = String(_loc3_.next());
            _loc6_ = Math.round(param1[_loc4_]);
            _loc2_ = param1.getLevelAdd(_loc4_);
            if(_loc6_ > 0)
            {
               _loc5_ = AttrManager.attributeToName(_loc4_);
               _loc7_ = {
                  "name":_loc5_,
                  "num":_loc6_,
                  "sign":": ",
                  "attributeName":_loc4_
               };
               _loc8_.push(_loc7_);
            }
         }
         return _loc8_;
      }
      
      public static function getArrayObjects(param1:Array, param2:Boolean = false) : Object
      {
         var data:Object;
         var o:Object;
         var param:String;
         var value:Number;
         var name:String;
         var datas:Array = param1;
         var isResist:Boolean = param2;
         var setData:* = function(param1:String, param2:Object):void
         {
            if(!nameValues[param1])
            {
               nameValues[param1] = param2;
            }
            else
            {
               nameValues[param1].num += param2.num;
            }
         };
         var nameValues:Object = {};
         var iterator:IIterator = AttrManager.iterator;
         var i:int = 0;
         while(i < datas.length)
         {
            o = datas[i];
            iterator.reset();
            while(iterator.hasNext())
            {
               param = String(iterator.next());
               value = Math.round(o[param]);
               if(value != 0 && !isNaN(value))
               {
                  name = AttrManager.attributeToName(param);
                  data = {
                     "name":name,
                     "num":value,
                     "sign":": ",
                     "attributeName":param
                  };
                  if(isResist)
                  {
                     if(AttrManager.isResist(param))
                     {
                        setData(name,data);
                     }
                  }
                  else
                  {
                     setData(name,data);
                  }
               }
            }
            i = i + 1;
         }
         return nameValues;
      }
      
      public static function getNameValuesByObject(param1:Object, param2:String = "+") : Array
      {
         var _loc4_:String = null;
         var _loc6_:Number = NaN;
         var _loc5_:String = null;
         var _loc7_:Array = [];
         var _loc3_:IIterator = AttrManager.iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc4_ = String(_loc3_.next());
            if(param1.hasOwnProperty(_loc4_))
            {
               _loc6_ = Math.round(param1[_loc4_]);
               if(_loc6_ != 0)
               {
                  _loc5_ = AttrManager.attributeToName(_loc4_);
                  _loc7_.push(_loc5_ + param2 + _loc6_);
               }
            }
         }
         return _loc7_;
      }
      
      public static function getEquInjectNumber(param1:ItemVo, param2:String, param3:Number) : Number
      {
         var _loc5_:int = param1.injectLevel;
         var _loc4_:EquInjectVo = Unify.vo(param1.id + "_" + _loc5_,"EquInject") as EquInjectVo;
         return Math.round(_loc4_[param2] * param3);
      }
      
      public static function getEquExtractNumber(param1:ItemVo, param2:String, param3:Number) : Number
      {
         var _loc7_:Number = NaN;
         var _loc5_:int = int(param1.extract.level);
         var _loc6_:Number = 0;
         var _loc4_:EquExtractVo = Unify.vo(param1.configVo.equExtractId,"EquExtract");
         if(_loc4_)
         {
            _loc7_ = Number(_loc4_[param2][_loc5_]);
            _loc6_ = Math.round(_loc7_ * param3);
         }
         return _loc6_;
      }
      
      public static function sortByAttrName(param1:Array, param2:Array) : void
      {
         var array:Array = param1;
         var attrNames:Array = param2;
         array.sort(function(param1:*, param2:*):int
         {
            return attrNames.indexOf(param1.attrName) - attrNames.indexOf(param2.attrName);
         });
      }
   }
}

