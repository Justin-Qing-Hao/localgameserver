package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.Singleton;
   import controllers.ClickRoleHead;
   import models.vo.UserVO;
   import models.vo.module.ComposeVo;
   import models.vo.module.EquipmentVo;
   import models.vo.module.SpiritCoreVo;
   import models.vo.module.SpiritOrbAttVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.refine.Equ2RefineExpVo;
   import models.vo.refine.Equ2RefineVo;
   import modules.abc.AttrManager;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;

   public class RefineEquipManager extends Singleton
   {

      private var _index:int = 0;

      public function RefineEquipManager()
      {
         super();
      }

      public static function getIns() : RefineEquipManager
      {
         return Singleton.getIns(RefineEquipManager);
      }

      public function set index(param1:int) : void
      {
         _index = param1;
      }

      public function get index() : int
      {
         return _index;
      }

      public function clacStrongExp(param1:int, param2:int, param3:Object, param4:int) : Object
      {
         var _loc5_:Equ2RefineExpVo = null;
         var _loc10_:int = 0;
         var _loc8_:Equ2RefineVo = Unify.vo(param1,"Equ2Refine");
         var _loc11_:Number = _loc8_.exp * param2 + param3.exp;
         var _loc9_:int = int(param3.lv);
         var _loc12_:Number = 0;
         var _loc7_:Number = 0;
         var _loc13_:int = 0;
         while(true)
         {
            _loc5_ = getRefineExpVo(_loc9_ + 1,param4);
            if(!_loc5_)
            {
               break;
            }
            if(_loc11_ < _loc5_.exp)
            {
               _loc12_ += (param2 - _loc13_) * _loc5_.spirit;
               break;
            }
            _loc7_ += _loc5_.exp;
            _loc10_ = Math.ceil(Math.max(0,_loc7_ - param3.exp) / _loc8_.exp);
            _loc12_ += (_loc10_ - _loc13_) * _loc5_.spirit;
            _loc13_ = _loc10_;
            _loc11_ -= _loc5_.exp;
            _loc9_++;
         }
         var _loc6_:Object = {
            "exp":_loc11_,
            "lv":_loc9_,
            "spirit":_loc12_
         };
         if(!getRefineExpVo(_loc9_ + 1,param4))
         {
            _loc6_.exp = 0;
            _loc6_.isMax = true;
            _loc6_.maxCount = 0;
         }
         return _loc6_;
      }

      public function calcStrongMaxCount(param1:int, param2:Object, param3:int) : int
      {
         var _loc9_:Equ2RefineVo = Unify.vo(param1,"Equ2Refine");
         if(!_loc9_ || _loc9_.exp <= 0)
         {
            return 0;
         }
         var _loc8_:int = int(param2.lv);
         var _loc6_:Number = 0;
         var _loc5_:Equ2RefineExpVo = getRefineExpVo(_loc8_ + 1,param3);
         if(!_loc5_)
         {
            return 0;
         }
         _loc6_ = _loc5_.exp - param2.exp;
         _loc8_++;
         while(true)
         {
            _loc5_ = getRefineExpVo(_loc8_ + 1,param3);
            if(!_loc5_)
            {
               break;
            }
            _loc6_ += _loc5_.exp;
            _loc8_++;
         }
         if(_loc6_ <= 0)
         {
            return 0;
         }
         var _loc7_:int = Math.ceil(_loc6_ / _loc9_.exp);
         var _loc4_:int = Unify.getItemNumById(param1);
         return _loc7_ > _loc4_ ? _loc4_ : _loc7_;
      }

      private function getRefineExpVo(param1:int, param2:int) : Equ2RefineExpVo
      {
         var _loc3_:Array = Unify.vos("Equ2RefineExp");
         for each(var _loc4_:Equ2RefineExpVo in _loc3_)
         {
            if(_loc4_.level == param1 && _loc4_.type == param2)
            {
               return _loc4_;
            }
         }
         return null;
      }

      public function getEquipLevel(param1:String, param2:UserVO = null) : int
      {
         var _loc3_:int = ClickRoleHead.index;
         var _loc4_:Object = getStengthPart(_loc3_);
         if(param2)
         {
            _loc4_ = param2.equipments.strengthPart;
         }
         if(!_loc4_)
         {
            return 0;
         }
         var _loc5_:Object = _loc4_[param1];
         if(!_loc5_)
         {
            return 0;
         }
         return int(_loc5_.lv) || 0;
      }

      public function getPartItem(param1:String, param2:String = null, param3:int = 0) : Object
      {
         var _loc4_:Object = null;
         if(param3 == 0)
         {
            _loc4_ = Unify.player.p1.equipments.strengthPart[param1];
         }
         else
         {
            _loc4_ = Unify.player.p2.equipments.strengthPart[param1];
         }
         if(_loc4_)
         {
            _loc4_ = Unify.deepClone(_loc4_);
         }
         else
         {
            _loc4_ = {
               "lv":0,
               "exp":0
            };
         }
         if(param2 && _loc4_[param2])
         {
            _loc4_ = _loc4_[param2];
         }
         return _loc4_;
      }

      public function getComposeByLabelType(param1:int) : Array
      {
         var _loc7_:String = null;
         var _loc6_:Object = null;
         var _loc2_:Array = [];
         var _loc5_:Object = {};
         var _loc4_:Array = Unify.vos("Compose");
         var _loc3_:Array = [];
         for each(var _loc8_:ComposeVo in _loc4_)
         {
            if(_loc8_.labelType == param1 && Unify.checkRole(_loc8_.roleConditions))
            {
               _loc3_.push(_loc8_);
            }
         }
         _loc3_.sortOn("order",2 | 0x10);
         for each(_loc8_ in _loc3_)
         {
            _loc7_ = String(_loc8_.label);
            _loc6_ = _loc5_[_loc7_];
            if(!_loc6_)
            {
               _loc6_ = {
                  "name":_loc8_.labelName,
                  "list":[]
               };
               _loc5_[_loc7_] = _loc6_;
               _loc2_.push(_loc6_);
            }
            _loc6_.list.push({
               "id":_loc8_.id,
               "labelName":_loc8_.name
            });
         }
         return _loc2_;
      }

      public function getMakeData(param1:int) : Object
      {
         var _loc8_:ComposeVo = Unify.vo(param1,"Compose") as ComposeVo;
         var _loc5_:Array = [_loc8_.targetId];
         var _loc6_:Array = _loc8_.consume_subType.split(",");
         for each(var _loc2_:String in _loc6_)
         {
            _loc5_.push(int(_loc2_));
         }
         var _loc4_:Array = [1];
         var _loc7_:Array = _loc8_.consume_count.split(",");
         for each(var _loc3_:String in _loc7_)
         {
            _loc4_.push(int(_loc3_));
         }
         return {
            "ids":_loc5_,
            "nums":_loc4_
         };
      }

      public function getNewAttr(param1:ItemVo, param2:ItemVo) : String
      {
         var _loc7_:String = null;
         var _loc3_:Array = null;
         var _loc15_:Array = null;
         var _loc10_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         if(!param1 || !param2)
         {
            return "";
         }
         var _loc4_:EquipmentVo = Unify.vo(param2.id,"Equipment") as EquipmentVo;
         var _loc16_:EquipmentVo = Unify.vo(param1.id,"Equipment") as EquipmentVo;
         if(!_loc4_ || !_loc16_)
         {
            return "";
         }
         var _loc13_:Array = [];
         var _loc5_:IIterator = AttrManager.iterator;
         _loc5_.reset();
         while(_loc5_.hasNext())
         {
            _loc7_ = String(_loc5_.next());
            if(!(!_loc4_.hasOwnProperty(_loc7_) || !_loc16_.hasOwnProperty(_loc7_)))
            {
               _loc3_ = String(_loc4_[_loc7_]).split(";");
               _loc15_ = String(_loc16_[_loc7_]).split(";");
               if(!(_loc3_.length != 2 || _loc15_.length != 2))
               {
                  _loc10_ = Number(_loc3_[0]);
                  _loc9_ = Number(_loc3_[1]);
                  _loc14_ = Number(_loc15_[0]);
                  _loc6_ = Number(_loc15_[1]);
                  _loc8_ = Number(param2[_loc7_]);
                  if(!(isNaN(_loc8_) || _loc8_ <= 0 || _loc10_ == _loc9_ && _loc9_ == 0))
                  {
                     if(_loc10_ == _loc9_)
                     {
                        _loc11_ = _loc6_;
                     }
                     else
                     {
                        _loc12_ = (_loc8_ - _loc10_) / (_loc9_ - _loc10_);
                        if(_loc12_ < 0)
                        {
                           _loc12_ = 0;
                        }
                        else if(_loc12_ > 1)
                        {
                           _loc12_ = 1;
                        }
                        _loc11_ = Math.floor(_loc14_ + (_loc6_ - _loc14_) * _loc12_);
                        if(_loc11_ < _loc14_)
                        {
                           _loc11_ = _loc14_;
                        }
                        else if(_loc11_ > _loc6_)
                        {
                           _loc11_ = _loc6_;
                        }
                     }
                     param1[_loc7_] = _loc11_;
                     _loc13_.push(AttrManager.attributeToName(_loc7_) + ": " + _loc11_ + " (" + _loc14_ + "-" + _loc6_ + ")");
                  }
               }
            }
         }
         return _loc13_.join("\n");
      }

      public function calcLevelAttr(param1:ItemVo, param2:Object) : void
      {
         var _loc8_:Object = null;
         var _loc5_:ItemVo = null;
         var _loc7_:Object = null;
         if(!param1)
         {
            return;
         }
         if(param1.part == "core")
         {
            calcCoreAttribute(param1,param2);
            return;
         }
         if(!param2 || !param2.hasOwnProperty(param1.part))
         {
            return;
         }
         var _loc9_:Object = param2[param1.part];
         if(!_loc9_)
         {
            return;
         }
         var _loc6_:int = int(_loc9_.lv);
         param1.inlayInfo = [];
         param1.level = _loc6_;
         for(var _loc3_:String in _loc9_)
         {
            if(_loc3_.indexOf("orv") >= 0)
            {
               _loc8_ = _loc9_[_loc3_];
               if(!(!_loc8_ || int(_loc8_.orvId) <= 0))
               {
                  _loc5_ = new ItemVo(int(_loc8_.orvId),1);
                  _loc5_.level = int(_loc8_.lv);
                  _loc7_ = getSpiritOrbAttrs(_loc5_.id,_loc5_.level);
                  for(var _loc4_:String in _loc7_)
                  {
                     if(_loc5_.hasOwnProperty(_loc4_))
                     {
                        _loc5_[_loc4_] = Number(_loc7_[_loc4_]);
                     }
                  }
                  _loc5_.level = 0;
                  param1.inlayInfo.push(_loc5_);
               }
            }
         }
      }

      public function getSpiritOrbAttrs(param1:int, param2:int = 0) : Object
      {
         var _loc5_:String = null;
         var _loc7_:String = null;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:Object = {};
         var _loc9_:SpiritOrbAttVo = Unify.vo(param1,"SpiritOrbAtt") as SpiritOrbAttVo;
         if(!_loc9_)
         {
            return _loc3_;
         }
         var _loc4_:IIterator = AttrManager.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc5_ = String(_loc4_.next());
            _loc7_ = _loc5_ + "Add";
            if(!(!_loc9_.hasOwnProperty(_loc5_) || !_loc9_.hasOwnProperty(_loc7_)))
            {
               _loc6_ = Number(_loc9_[_loc5_]);
               _loc8_ = Number(_loc9_[_loc7_]);
               if(isNaN(_loc6_))
               {
                  _loc6_ = 0;
               }
               if(isNaN(_loc8_))
               {
                  _loc8_ = 0;
               }
               if(!(_loc6_ == 0 && _loc8_ == 0))
               {
                  _loc3_[_loc5_] = _loc6_ + Math.round(param2 * _loc8_ + 0.0001);
               }
            }
         }
         return _loc3_;
      }

      public function getSpiritOrbAttrsAdd(param1:int, param2:int = 0) : Array
      {
         var _loc5_:String = null;
         var _loc9_:String = null;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc6_:String = null;
         var _loc8_:String = null;
         var _loc3_:Array = [];
         var _loc11_:SpiritOrbAttVo = Unify.vo(param1,"SpiritOrbAtt") as SpiritOrbAttVo;
         if(!_loc11_)
         {
            return _loc3_;
         }
         var _loc4_:IIterator = AttrManager.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc5_ = String(_loc4_.next());
            _loc9_ = _loc5_ + "Add";
            if(!(!_loc11_.hasOwnProperty(_loc5_) || !_loc11_.hasOwnProperty(_loc9_)))
            {
               _loc7_ = Number(_loc11_[_loc5_]);
               _loc10_ = Number(_loc11_[_loc9_]);
               if(isNaN(_loc7_))
               {
                  _loc7_ = 0;
               }
               if(isNaN(_loc10_))
               {
                  _loc10_ = 0;
               }
               if(!(_loc7_ == 0 && _loc10_ == 0))
               {
                  _loc6_ = AttrManager.attributeToName(_loc5_);
                  _loc8_ = "";
                  if(param2 > 0)
                  {
                     _loc8_ = "+(" + Math.round(param2 * _loc10_ + 0.0001) + ")";
                  }
                  _loc3_.push(_loc6_ + "：" + _loc7_ + _loc8_);
               }
            }
         }
         return _loc3_;
      }

      public function getSpiritOrbAttrsAddByPart(param1:String, param2:int) : Array
      {
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc8_:SpiritOrbAttVo = Unify.vo(param2,"SpiritOrbAtt") as SpiritOrbAttVo;
         var _loc4_:String = _loc8_.part;
         var _loc6_:Object = getStengthPart(ClickRoleHead.index);
         var _loc7_:Object = _loc6_ ? _loc6_[param1] : null;
         if(_loc7_)
         {
            _loc5_ = _loc7_[_loc4_];
            if(_loc5_)
            {
               _loc3_ = int(int(_loc5_.lv) || 0);
            }
         }
         return getSpiritOrbAttrsAdd(param2,_loc3_);
      }

      public function getSpiritOrbAttrsSplit(param1:int, param2:int = 0) : Object
      {
         var _loc5_:String = null;
         var _loc8_:String = null;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc3_:Object = {
            "base":{},
            "add":{}
         };
         var _loc11_:SpiritOrbAttVo = Unify.vo(param1,"SpiritOrbAtt") as SpiritOrbAttVo;
         if(!_loc11_)
         {
            return _loc3_;
         }
         var _loc6_:Object = _loc3_.base;
         var _loc9_:Object = _loc3_.add;
         var _loc4_:IIterator = AttrManager.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc5_ = String(_loc4_.next());
            _loc8_ = _loc5_ + "Add";
            if(!(!_loc11_.hasOwnProperty(_loc5_) || !_loc11_.hasOwnProperty(_loc8_)))
            {
               _loc7_ = Number(_loc11_[_loc5_]);
               _loc10_ = Number(_loc11_[_loc8_]);
               if(isNaN(_loc7_))
               {
                  _loc7_ = 0;
               }
               if(isNaN(_loc10_))
               {
                  _loc10_ = 0;
               }
               if(!(_loc7_ == 0 && _loc10_ == 0))
               {
                  _loc6_[_loc5_] = _loc7_;
                  _loc9_[_loc5_] = Math.round(param2 * _loc10_ + 0.0001);
               }
            }
         }
         return _loc3_;
      }

      private function addAttrValue(param1:Object, param2:String, param3:Number) : void
      {
         if(isNaN(param3))
         {
            return;
         }
         if(!param1.hasOwnProperty(param2))
         {
            param1[param2] = 0;
         }
         var _loc4_:String = param2;
         var _loc5_:Number = param1[_loc4_] + param3;
         param1[_loc4_] = _loc5_;
      }

      public function getAllAttribute(param1:int = 0) : Object
      {
         var _loc12_:Vector.<ItemVo> = undefined;
         var _loc11_:Object = null;
         var _loc6_:String = null;
         var _loc8_:Object = null;
         var _loc7_:Object = null;
         var _loc2_:Object = {};
         var _loc4_:IIterator = AttrManager.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc2_[String(_loc4_.next())] = 0;
         }
         var _loc10_:Object = getStengthPart(param1);
         if(!_loc10_)
         {
            return _loc2_;
         }
         if(param1 == 0)
         {
            _loc12_ = Unify.player.p1.equipments.realEquip_1;
            if(Unify.player.p1.equipments.core)
            {
               _loc12_.push(Unify.player.p1.equipments.core);
            }
         }
         else
         {
            _loc12_ = Unify.player.p2.equipments.realEquip_1;
            if(Unify.player.p2.equipments.core)
            {
               _loc12_.push(Unify.player.p2.equipments.core);
            }
         }
         if(!_loc12_)
         {
            return _loc2_;
         }
         for each(var _loc9_:ItemVo in _loc12_)
         {
            if(_loc9_)
            {
               _loc11_ = _loc10_[_loc9_.part];
               calcLevelAttr(_loc9_,_loc10_);
               if(_loc9_.part == "core")
               {
                  _loc4_.reset();
                  while(_loc4_.hasNext())
                  {
                     _loc6_ = String(_loc4_.next());
                     if(_loc9_.hasOwnProperty(_loc6_))
                     {
                        addAttrValue(_loc2_,_loc6_,Number(_loc9_[_loc6_]) + _loc9_.getLevelAdd(_loc6_));
                     }
                  }
               }
               if(_loc11_)
               {
                  for(var _loc3_:String in _loc11_)
                  {
                     _loc8_ = _loc11_[_loc3_];
                     if(!(!_loc8_ || !_loc8_.hasOwnProperty("orvId") || int(_loc8_.orvId) <= 0))
                     {
                        _loc7_ = getSpiritOrbAttrs(int(_loc8_.orvId),int(_loc8_.lv));
                        for(var _loc5_:String in _loc7_)
                        {
                           addAttrValue(_loc2_,_loc5_,Number(_loc7_[_loc5_]));
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }

      public function getOrvAvgLevel(param1:int = 0) : Number
      {
         var _loc2_:Object = getStengthPart(param1);
         if(!_loc2_)
         {
            return 0;
         }
         return getOrvAvgLevelBy(_loc2_);
      }

      public function getOrvAvgLevelBy(param1:Object) : Number
      {
         var _loc8_:Object = null;
         var _loc7_:Object = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = 0;
         var _loc5_:int = 0;
         for(var _loc6_:String in param1)
         {
            _loc8_ = param1[_loc6_];
            if(_loc8_)
            {
               for(var _loc2_:String in _loc8_)
               {
                  _loc7_ = _loc8_[_loc2_];
                  if(!(!_loc7_ || !_loc7_.hasOwnProperty("orvId") || int(_loc7_.orvId) <= 0))
                  {
                     _loc4_ = Number(_loc7_.lv);
                     if(isNaN(_loc4_))
                     {
                        _loc4_ = 0;
                     }
                     _loc3_ += _loc4_;
                     _loc5_++;
                  }
               }
            }
         }
         if(_loc5_ == 0)
         {
            return 0;
         }
         return Math.floor(_loc3_ / 9);
      }

      private function updateBodyItemVo(param1:Object) : void
      {
         var _loc2_:Equipment = param1.e;
         _loc2_.removeItem(param1.oldVo);
         _loc2_.addItem(param1.newVo);
      }

      public function updateBodyAttribute(param1:Object) : void
      {
         var _loc4_:Equipment = Unify.player.p1.equipments;
         var _loc3_:Object = getStengthPart(param1.index);
         if(param1.index == 1)
         {
            _loc4_ = Unify.player.p2.equipments;
         }
         var _loc5_:ItemVo = _loc4_[param1.part];
         var _loc2_:ItemVo = null;
         if(_loc5_)
         {
            _loc2_ = _loc5_.clone;
            _loc2_.inlayInfo = [];
            calcLevelAttr(_loc2_,_loc3_);
            updateBodyItemVo({
               "e":_loc4_,
               "oldVo":_loc5_,
               "newVo":_loc2_
            });
         }
      }

      public function updateCore(param1:Object) : void
      {
         var _loc4_:Equipment = Unify.player.p1.equipments;
         var _loc3_:Object = getStengthPart(index);
         if(param1.index == 1)
         {
            _loc4_ = Unify.player.p2.equipments;
         }
         var _loc5_:ItemVo = _loc4_.core;
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1.equip);
         updateBodyItemVo({
            "e":_loc4_,
            "oldVo":_loc5_,
            "newVo":_loc2_
         });
      }

      public function calcCoreAttribute(param1:ItemVo, param2:Object) : void
      {
         var _loc4_:String = null;
         var _loc3_:SpiritCoreVo = null;
         var _loc10_:String = null;
         var _loc8_:Number = NaN;
         var _loc7_:EquipmentVo = Unify.vo(param1.id,"Equipment");
         var _loc9_:Number = 1;
         if(param1.injectLevel > 0)
         {
            _loc4_ = _loc7_.series + "_" + param1.injectLevel;
            _loc3_ = Unify.vo(_loc4_,"SpiritCore");
            if(_loc3_)
            {
               _loc9_ = 1 + _loc3_.attUp;
            }
         }
         var _loc6_:Number = getOrvAvgLevelBy(param2);
         var _loc5_:IIterator = AttrManager.iterator;
         _loc5_.reset();
         while(_loc5_.hasNext())
         {
            _loc10_ = String(_loc5_.next());
            if(_loc7_.hasOwnProperty(_loc10_))
            {
               _loc8_ = (Number(param1.orgData[_loc10_]) || 0) * _loc9_ + (Number(_loc7_[_loc10_ + "Add"] || 0)) * _loc6_;
               if(_loc8_)
               {
                  param1[_loc10_] = (param1.orgData[_loc10_] || 0) + _loc8_;
               }
            }
         }
      }

      public function calcCoreAttribute2(param1:ItemVo) : Object
      {
         var _loc3_:String = null;
         var _loc2_:SpiritCoreVo = null;
         var _loc12_:String = null;
         var _loc7_:String = null;
         var _loc9_:Number = NaN;
         var _loc8_:EquipmentVo = Unify.vo(param1.id,"Equipment");
         var _loc10_:Number = 1;
         if(param1.injectLevel > 0)
         {
            _loc3_ = _loc8_.series + "_" + param1.injectLevel;
            _loc2_ = Unify.vo(_loc3_,"SpiritCore");
            if(_loc2_)
            {
               _loc10_ = 1 + _loc2_.attUp;
            }
         }
         var _loc5_:int = 0;
         if(Unify.hasP2)
         {
            if(Unify.player.p2.equipments.core.entityId == param1.entityId)
            {
               _loc5_ = 1;
            }
         }
         var _loc11_:Object = {};
         var _loc6_:Number = getOrvAvgLevel(_loc5_);
         var _loc4_:IIterator = AttrManager.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc12_ = String(_loc4_.next());
            if(_loc8_.hasOwnProperty(_loc12_))
            {
               _loc7_ = _loc12_ + "Add";
               _loc9_ = (Number(_loc8_[_loc12_]) || 0) * _loc10_ + (Number(_loc8_[_loc7_] || 0)) * _loc6_;
               if(_loc9_)
               {
                  _loc11_[_loc12_] = _loc8_[_loc12_] || 0;
                  _loc11_[_loc7_] = _loc9_;
               }
            }
         }
         return _loc11_;
      }

      public function checkIsBagItem(param1:ItemVo) : ItemVo
      {
         if(!ItemPart.isRoleEquip2ByPart(param1.part))
         {
            return param1;
         }
         if(checkEquipHasItem(Unify.player.p1.equipments,param1))
         {
            return param1;
         }
         if(Unify.hasP2 && checkEquipHasItem(Unify.player.p2.equipments,param1))
         {
            return param1;
         }
         var _loc2_:ItemVo = param1.clone;
         _loc2_.inlayInfo = [];
         calcLevelAttr(_loc2_,getStengthPart(ClickRoleHead.index) || {});
         return _loc2_;
      }

      private function checkEquipHasItem(param1:Equipment, param2:ItemVo) : Boolean
      {
         var _loc3_:Vector.<ItemVo> = param1.realEquip_1;
         for each(var _loc4_:ItemVo in _loc3_)
         {
            if(_loc4_)
            {
               if(param2.entityId)
               {
                  if(_loc4_.entityId == param2.entityId)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }

      public function updateStengthPart(param1:Object) : void
      {
         if(param1.strengthPart)
         {
            if(param1.index == 0)
            {
               Unify.player.p1.equipments.strengthPart = param1.strengthPart;
            }
            else
            {
               Unify.player.p2.equipments.strengthPart = param1.strengthPart;
            }
         }
      }

      public function getStengthPart(param1:int = 0) : Object
      {
         if(param1 == 0)
         {
            return Unify.player.p1.equipments.strengthPart;
         }
         return Unify.player.p2.equipments.strengthPart;
      }
   }
}
