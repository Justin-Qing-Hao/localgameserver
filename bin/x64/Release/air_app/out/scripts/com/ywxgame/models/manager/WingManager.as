package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.BagVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingIdVo;
   import models.vo.wing.WingVo;
   import modules.abc.AttrManager;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class WingManager extends Singleton
   {
      
      private var _currWingItemVo:ItemVo;
      
      public function WingManager()
      {
         super();
      }
      
      public static function getIns() : WingManager
      {
         return Singleton.getIns(WingManager);
      }
      
      public function get currWingItemVo() : ItemVo
      {
         return _currWingItemVo;
      }
      
      public function set currWingItemVo(param1:ItemVo) : void
      {
         _currWingItemVo = param1;
      }
      
      public function getWingIdData() : Array
      {
         var i:int;
         var o:WingIdVo;
         var itemVo:ItemVo;
         var checkLevel:* = function(param1:ItemVo, param2:int):void
         {
            var _loc3_:WingIdVo = null;
            i = 0;
            while(i < values.length)
            {
               _loc3_ = values[i];
               if(_loc3_.id == param1.id)
               {
                  _loc3_.level = param1.level;
                  _loc3_.orderOwn = param2;
                  if(Unify.u1.wingSkill == param1.wingSkillId)
                  {
                     _loc3_.orderOwn = 3 > param2 ? param2 : 3;
                  }
                  if(Unify.hasP2 && Unify.u2.wingSkill == param1.wingSkillId)
                  {
                     _loc3_.orderOwn = 3 > param2 ? param2 : 3;
                  }
               }
               i = i + 1;
            }
         };
         var values:Array = [];
         var wingIds:Array = ItemVoManager.getIns().getConfigVosByKey("WingId",false);
         var bag:BagVO = BagModelManager.getIns().wings;
         var iterator:IIterator = bag.iterator;
         iterator.reset();
         i = 0;
         while(i < wingIds.length)
         {
            o = wingIds[i];
            values.push(o.clone);
            i = i + 1;
         }
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            checkLevel(itemVo,4);
         }
         itemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo1);
         if(itemVo)
         {
            checkLevel(itemVo,1);
         }
         itemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo2);
         if(itemVo)
         {
            checkLevel(itemVo,2);
         }
         Unify.arraySortByParams(values,["orderOwn","order"]);
         return values;
      }
      
      public function getOneWingValue(param1:WingVo) : String
      {
         var _loc4_:String = null;
         var _loc7_:int = 0;
         var _loc2_:String = null;
         var _loc6_:WingVo = null;
         var _loc5_:String = "";
         var _loc3_:int = 0;
         _loc7_ = 1;
         while(_loc7_ <= param1.level)
         {
            _loc2_ = param1.originalWingId + "_" + _loc7_;
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"Wing") as WingVo;
            if(_loc3_ == 0)
            {
               _loc4_ = _loc6_.attributeT;
               _loc3_ = _loc6_.attributeV;
            }
            else
            {
               _loc3_ += _loc6_.attributeV;
            }
            _loc7_++;
         }
         return _loc5_ + (AttrManager.attributeToName(_loc4_) + "+" + _loc3_);
      }
      
      private function getBodyWingItemVo(param1:UserVO) : ItemVo
      {
         var _loc2_:ItemVo = null;
         if(param1 && param1.equipments.wing)
         {
            _loc2_ = param1.equipments.wing;
         }
         return _loc2_;
      }
      
      public function getAllWingValue() : Object
      {
         var itemVos:Array;
         var itemVo:ItemVo;
         var i:int;
         var extract:* = function(param1:int, param2:int):void
         {
            var _loc5_:int = 0;
            var _loc3_:String = null;
            var _loc4_:WingVo = null;
            _loc5_ = 1;
            while(_loc5_ <= param2)
            {
               _loc3_ = param1 + "_" + _loc5_;
               _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc3_,"Wing") as WingVo;
               if(value[_loc4_.attributeT] == null)
               {
                  value[_loc4_.attributeT] = {"num":_loc4_.attributeV};
               }
               else
               {
                  value[_loc4_.attributeT].num += _loc4_.attributeV;
               }
               _loc5_++;
            }
         };
         var value:Object = {};
         var iterator:IIterator = BagModelManager.getIns().wings.iterator;
         iterator.reset();
         itemVos = [];
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            itemVos.push(itemVo);
         }
         itemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo1);
         if(itemVo)
         {
            itemVos.push(itemVo);
         }
         itemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo2);
         if(itemVo)
         {
            itemVos.push(itemVo);
         }
         i = 0;
         while(i < itemVos.length)
         {
            itemVo = itemVos[i];
            extract(itemVo.id,itemVo.level);
            i = i + 1;
         }
         return value;
      }
      
      public function getWingFeatherValue(param1:int) : Object
      {
         var _loc8_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Object = {"power":0};
         var _loc6_:ItemVo = getWingItemVo(param1);
         if(_loc6_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.inlayInfo.length)
            {
               _loc3_ = _loc6_.inlayInfo[_loc8_];
               _loc4_.power += _loc3_.power;
               _loc2_ = AttributeValue.getItemVoValues(_loc3_);
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  _loc5_ = _loc2_[_loc7_];
                  if(_loc4_[_loc5_.attributeName] == null)
                  {
                     _loc4_[_loc5_.attributeName] = {"num":_loc5_.num};
                  }
                  else
                  {
                     _loc4_[_loc5_.attributeName].num += _loc5_.num;
                  }
                  _loc7_++;
               }
               _loc8_++;
            }
         }
         return _loc4_;
      }
      
      public function getWingResourceId(param1:int, param2:int, param3:int = -1) : int
      {
         var _loc6_:int = 0;
         var _loc4_:WingVo = null;
         var _loc7_:int = 0;
         var _loc8_:ItemVo = getWingItemVo(param1);
         if(param3 > 0)
         {
            _loc6_ = param3;
         }
         else if(_loc8_)
         {
            _loc6_ = _loc8_.wingFacade;
         }
         else
         {
            _loc4_ = getWingVo(param1,1);
            _loc6_ = _loc4_.wingFacade;
         }
         var _loc5_:WingFacadeVo = ItemVoManager.getIns().getConfigVoById(_loc6_,"WingFacade") as WingFacadeVo;
         return int(_loc5_.getResourceId(param2));
      }
      
      public function getWingVo(param1:int, param2:int) : WingVo
      {
         return ItemVoManager.getIns().getConfigVoById(param1 + "_" + param2,"Wing") as WingVo;
      }
      
      public function getWingItemVo(param1:int) : ItemVo
      {
         var _loc2_:ItemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo1);
         if(_loc2_ && _loc2_.id == param1)
         {
            _loc2_.pos = 1;
         }
         else
         {
            _loc2_ = null;
         }
         if(_loc2_ == null)
         {
            _loc2_ = getBodyWingItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc2_ && _loc2_.id == param1)
            {
               _loc2_.pos = 2;
            }
            else
            {
               _loc2_ = null;
            }
         }
         if(_loc2_ == null)
         {
            _loc2_ = BagModelManager.getIns().wings.getItemById(param1,false);
            if(_loc2_)
            {
               _loc2_.pos = -1;
            }
         }
         return _loc2_;
      }
      
      private function updateBodyItemVo(param1:Object) : void
      {
         var _loc3_:Equipment = param1.e;
         var _loc2_:ItemVo = param1.v;
         var _loc4_:Object = param1.o;
         _loc3_.removeItem(_loc2_);
         _loc2_.buildFromObject(_loc4_);
         _loc3_.addItem(_loc2_);
      }
      
      public function updateWingItemVo(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:ItemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo1);
         if(_loc3_ && _loc3_.id == param1.id)
         {
            updateBodyItemVo({
               "e":UserModelManager.getIns().playerUserVo1.equipments,
               "v":_loc3_,
               "o":param1
            });
            _loc2_ = true;
            UserModelManager.getIns().playerUserVo1.updateWingSkill();
         }
         else
         {
            _loc3_ = getBodyWingItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc3_ && _loc3_.id == param1.id)
            {
               updateBodyItemVo({
                  "e":UserModelManager.getIns().playerUserVo2.equipments,
                  "v":_loc3_,
                  "o":param1
               });
               _loc2_ = true;
               UserModelManager.getIns().playerUserVo2.updateWingSkill();
            }
         }
         if(_loc2_ == false)
         {
            BagModelManager.getIns().wings.updateItemByObject(param1);
         }
      }
      
      public function getInlayEmptyPos(param1:ItemVo) : int
      {
         var _loc3_:WingVo = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc7_:* = -1;
         if(param1.inlayInfo.length == 0)
         {
            _loc7_ = 0;
         }
         else
         {
            _loc3_ = getWingVo(param1.id,param1.level);
            _loc5_ = int(_loc3_.hole);
            _loc4_ = {};
            _loc6_ = 0;
            while(_loc6_ < param1.inlayInfo.length)
            {
               _loc2_ = param1.inlayInfo[_loc6_];
               _loc4_[_loc2_.pos] = _loc2_.pos;
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if(!_loc4_.hasOwnProperty(_loc6_))
               {
                  _loc7_ = _loc6_;
                  break;
               }
               _loc6_++;
            }
         }
         return _loc7_;
      }
      
      public function addBasicValue(param1:Object) : void
      {
         var _loc2_:WingVo = getWingVo(param1.id,param1.level);
         var _loc3_:Object = {
            "subType":_loc2_.attributeT,
            "count":_loc2_.attributeV
         };
         var _loc4_:UserVO = UserModelManager.getIns().playerUserVo1;
         _loc4_.addBasicValue(_loc3_);
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc4_ = UserModelManager.getIns().playerUserVo2;
            _loc4_.addBasicValue(_loc3_);
         }
      }
      
      public function updateWashFeather(param1:Object) : void
      {
         var _loc3_:Equipment = null;
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:ItemVo = null;
         var _loc2_:ItemVo = getBodyWingItemVo(UserModelManager.getIns().playerUserVo1);
         if(_loc2_ && _loc2_.entityId == _currWingItemVo.entityId)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo1.equipments;
         }
         else
         {
            _loc2_ = getBodyWingItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc2_ && _loc2_.entityId == _currWingItemVo.entityId)
            {
               _loc3_ = UserModelManager.getIns().playerUserVo2.equipments;
            }
         }
         if(_loc3_)
         {
            _loc3_.removeItem(_loc2_);
         }
         _loc6_ = 0;
         while(_loc6_ < _currWingItemVo.inlayInfo.length)
         {
            _loc5_ = _currWingItemVo.inlayInfo[_loc6_];
            if(_loc5_.entityId == param1.entityId)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(param1);
               _loc4_.pos = _loc5_.pos;
               _currWingItemVo.inlayInfo.splice(_loc6_,1,_loc4_);
            }
            _loc6_++;
         }
         if(_loc3_)
         {
            _loc3_.addItem(_currWingItemVo);
         }
      }
      
      public function updateWash(param1:Object) : void
      {
         _currWingItemVo.facades = param1.facades;
         _currWingItemVo.wingFacade = param1.wingFacade;
         _currWingItemVo.level = param1.level;
      }
      
      public function checkWingFacade(param1:ItemVo) : Boolean
      {
         var _loc3_:WingVo = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Boolean = false;
         if(param1)
         {
            _loc3_ = WingManager.getIns().getWingVo(param1.id,param1.level);
            _loc5_ = 0;
            while(_loc5_ < _loc3_.facadeId.length)
            {
               _loc2_ = _loc3_.facadeId[_loc5_];
               _loc4_ = wingFcadeActiveById(param1,_loc2_);
               if(_loc4_)
               {
                  return true;
               }
               _loc5_++;
            }
         }
         return false;
      }
      
      public function wingFcadeActiveById(param1:ItemVo, param2:int) : Boolean
      {
         var _loc4_:WingFacadeVo = null;
         var _loc3_:ConsumeVo = null;
         if(param1 && !param1.facades[param2])
         {
            _loc4_ = ItemVoManager.getIns().getConfigVoById(param2,"WingFacade") as WingFacadeVo;
            if(_loc4_.consume_type != "-1")
            {
               _loc3_ = ConsumeManager.getIns().getConsumeVoById(int(_loc4_.consume_subType),int(_loc4_.consume_count));
               if(_loc3_.hasItem)
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

