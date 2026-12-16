package models.vo.players
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   
   public class BagVO extends VoBasic
   {
      
      private var _itemMax:int;
      
      private var _itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var _iterator:IIterator;
      
      public function BagVO()
      {
         super();
         _iterator = new ItemVosIterator(_itemVos);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:ItemVo = null;
         for(var _loc2_:String in param1)
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(param1[_loc2_]);
            _itemVos.push(_loc3_);
         }
         startSort();
      }
      
      public function addItem(param1:ItemVo, param2:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.type == "item")
            {
               if(_loc3_.id == param1.id)
               {
                  _loc3_.count += param1.count;
                  _loc3_.isNew = param1.isNew;
                  return;
               }
            }
            else
            {
               if(_loc3_.entityId != null && _loc3_.entityId == param1.entityId)
               {
                  _itemVos.splice(_loc4_,1);
                  break;
               }
               if((_loc3_.type == null || _loc3_.type == "petBtlFuLu" || _loc3_.type == "petBtlTianFu") && _loc3_.id == param1.id)
               {
                  _loc3_.count += param1.count;
                  return;
               }
            }
            _loc4_++;
         }
         _itemVos.push(param1);
         if(param2)
         {
            startSort();
         }
      }
      
      public function pushItem(param1:ItemVo) : void
      {
         if(param1.type == "weaponSpirit")
         {
            if(!getItemByEntityId(param1.entityId,false))
            {
               _itemVos.push(param1);
            }
         }
         else
         {
            _itemVos.push(param1);
         }
      }
      
      public function unshiftItem(param1:ItemVo) : void
      {
         if(param1.type == "weaponSpirit")
         {
            if(!getItemByEntityId(param1.entityId,false))
            {
               _itemVos.push(param1);
            }
         }
         else
         {
            _itemVos.push(param1);
         }
      }
      
      public function Sort() : void
      {
         this.startSort();
      }
      
      private function startSort() : void
      {
         _itemVos.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:ItemVo, param2:ItemVo):int
            {
               var _loc3_:int = 0;
               var _loc4_:int = 0;
               if(ItemVoManager.getIns().hasConfigVoById(param1.id) && ItemVoManager.getIns().hasConfigVoById(param2.id))
               {
                  _loc3_ = ItemVoManager.getIns().getPropQuality(param1.id);
                  _loc4_ = ItemVoManager.getIns().getPropQuality(param2.id);
                  if(_loc3_ == _loc4_)
                  {
                     return param1.id - param2.id;
                  }
                  return _loc4_ - _loc3_;
               }
               return 0;
            };
         })());
      }
      
      public function removeItem(param1:ItemVo) : ItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         if(!param1.entityId)
         {
            _loc3_ = 0;
            while(_loc3_ < _itemVos.length)
            {
               _loc2_ = _itemVos[_loc3_];
               if(_loc2_.id == param1.id)
               {
                  if(param1.count == -1)
                  {
                     _loc2_.count = 0;
                  }
                  else
                  {
                     _loc2_.count -= param1.count;
                  }
                  if(_loc2_.count <= 0)
                  {
                     _itemVos.splice(_loc3_,1);
                  }
                  return _loc2_;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _itemVos.length)
            {
               _loc2_ = _itemVos[_loc3_];
               if(_loc2_.entityId && _loc2_.entityId == param1.entityId)
               {
                  _itemVos.splice(_loc3_,1);
                  return _loc2_;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function addItemById(param1:int, param2:int = 1) : void
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.id = param1;
         _loc3_.count = param2;
         addItem(_loc3_);
      }
      
      public function removeItemById(param1:int, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.id = param1;
         _loc3_.count = param2;
         return removeItem(_loc3_);
      }
      
      public function removeItemByEntityId(param1:String, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.entityId = param1;
         _loc3_.count = param2;
         return removeItem(_loc3_);
      }
      
      public function removeNoEnteyItemById(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.id == param1)
            {
               if(_loc2_.entityId == null)
               {
                  _itemVos.splice(_loc3_,1);
                  return;
               }
            }
            _loc3_++;
         }
      }
      
      public function getItemById(param1:int, param2:Boolean = true) : ItemVo
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.id == param1)
            {
               if(param2)
               {
                  return _loc3_.clone;
               }
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getItemByIdAndIndex(param1:int, param2:int, param3:Boolean = true) : ItemVo
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         _loc5_ = 0;
         while(_loc5_ < _itemVos.length)
         {
            _loc4_ = _itemVos[_loc5_];
            if(_loc4_.id == param1 && _loc4_.index == param2)
            {
               if(param3)
               {
                  return _loc4_.clone;
               }
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public function setItemCount(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.id == param1)
            {
               _loc3_.count += param2;
               if(_loc3_.count == 0)
               {
                  _itemVos.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
      }
      
      public function getItemNumById(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_.count;
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function getItemByEntityId(param1:String, param2:Boolean = true) : ItemVo
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.entityId == param1)
            {
               if(param2)
               {
                  return _loc3_.clone;
               }
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getItemByPropType(param1:int) : Vector.<ItemVo>
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:PropVo = null;
         var _loc3_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc5_ = 0;
         while(_loc5_ < _itemVos.length)
         {
            _loc4_ = _itemVos[_loc5_];
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc4_.id);
            if(_loc2_.propType == param1)
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function getArrayByPropType(param1:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc2_:PropVo = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _itemVos.length)
         {
            _loc6_ = _itemVos[_loc7_];
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc6_.id);
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               _loc3_ = int(param1[_loc5_]);
               if(_loc2_.propType == _loc3_)
               {
                  _loc4_.push(_loc6_);
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function updateItemByObject(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.entityId == param1.entityId)
            {
               _loc2_.buildFromObject(param1);
            }
            _loc3_++;
         }
      }
      
      public function getItemVoIndex(param1:int) : ItemVo
      {
         if(param1 < _itemVos.length)
         {
            return _itemVos[param1];
         }
         return null;
      }
      
      public function get iterator() : IIterator
      {
         return _iterator;
      }
      
      public function get hasEmptyNum() : int
      {
         return _itemMax - _itemVos.length;
      }
      
      public function get itemNum() : int
      {
         return _itemVos.length;
      }
      
      public function getHasItemById(param1:Number) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.type == "item")
            {
               if(_loc2_.id == param1)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get itemMax() : int
      {
         return _itemMax;
      }
      
      public function set itemMax(param1:int) : void
      {
         _itemMax = param1;
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import models.vo.players.ItemVo;

class ItemVosIterator implements IIterator
{
   
   private var _index:uint = 0;
   
   private var _collection:Vector.<ItemVo>;
   
   public function ItemVosIterator(param1:Vector.<ItemVo>)
   {
      super();
      _collection = param1;
      reset();
   }
   
   public function hasNext() : Boolean
   {
      return _index < _collection.length && _collection.length > 0;
   }
   
   public function next() : Object
   {
      return _collection[_index++];
   }
   
   public function reset() : void
   {
      _index = 0;
   }
}
