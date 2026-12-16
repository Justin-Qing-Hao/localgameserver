package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import controllers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.fairy.FairyHaloVo;
   import models.vo.fairy.FairyIdVo;
   import models.vo.fairy.FairyTrainVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.BagVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class FairyManager extends Singleton
   {
      
      private var _currItemVo:ItemVo;
      
      public function FairyManager()
      {
         super();
      }
      
      public static function getIns() : FairyManager
      {
         return Singleton.getIns(FairyManager);
      }
      
      public function get currItemVo() : ItemVo
      {
         return _currItemVo;
      }
      
      public function set currItemVo(param1:ItemVo) : void
      {
         _currItemVo = param1;
      }
      
      public function getFairyIdData2(param1:int = 0) : Array
      {
         var i:int;
         var o:FairyIdVo;
         var itemVo:ItemVo;
         var index:int = param1;
         var checkLevel:* = function(param1:ItemVo, param2:int):void
         {
            var _loc3_:FairyIdVo = null;
            i = 0;
            while(i < values.length)
            {
               _loc3_ = values[i];
               if(_loc3_.id == param1.id)
               {
                  _loc3_.step = param1.step;
                  _loc3_.orderOwn = param2;
               }
               i = i + 1;
            }
         };
         var values:Array = [];
         var ids:Array = ItemVoManager.getIns().getConfigVosByKey("FairyId");
         var bag:BagVO = BagModelManager.getIns().fairys;
         var iterator:IIterator = bag.iterator;
         iterator.reset();
         i = 0;
         while(i < ids.length)
         {
            o = ids[i];
            values.push(o.clone);
            i = i + 1;
         }
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            if(itemVo.index == index)
            {
               checkLevel(itemVo,3);
            }
         }
         if(index == 0)
         {
            itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
            if(itemVo)
            {
               checkLevel(itemVo,1);
            }
         }
         else if(index == 1)
         {
            itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
            if(itemVo)
            {
               checkLevel(itemVo,2);
            }
         }
         Unify.arraySortByParams(values,["orderOwn","order"]);
         return values;
      }
      
      public function getFairyIdData() : Array
      {
         var i:int;
         var o:FairyIdVo;
         var itemVo:ItemVo;
         var checkLevel:* = function(param1:ItemVo, param2:int):void
         {
            var _loc3_:FairyIdVo = null;
            i = 0;
            while(i < values.length)
            {
               _loc3_ = values[i];
               if(_loc3_.id == param1.id)
               {
                  _loc3_.step = param1.step;
                  _loc3_.orderOwn = param2;
               }
               i = i + 1;
            }
         };
         var values:Array = [];
         var ids:Array = ItemVoManager.getIns().getConfigVosByKey("FairyId");
         var bag:BagVO = BagModelManager.getIns().fairys;
         var iterator:IIterator = bag.iterator;
         iterator.reset();
         i = 0;
         while(i < ids.length)
         {
            o = ids[i];
            values.push(o.clone);
            i = i + 1;
         }
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            checkLevel(itemVo,3);
         }
         if(ClickRoleHead.index == 0)
         {
            itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
            if(itemVo)
            {
               checkLevel(itemVo,1);
            }
         }
         else if(ClickRoleHead.index == 1)
         {
            itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
            if(itemVo)
            {
               checkLevel(itemVo,2);
            }
         }
         Unify.arraySortByParams(values,["orderOwn","order"]);
         return values;
      }
      
      public function getAllActiveFairy() : Array
      {
         var _loc4_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc3_:BagVO = BagModelManager.getIns().fairys;
         var _loc1_:IIterator = _loc3_.iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            _loc4_ = _loc1_.next() as ItemVo;
            _loc2_.push(_loc4_);
         }
         if(ClickRoleHead.index == 0)
         {
            _loc4_ = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
            if(_loc4_)
            {
               _loc2_.push(_loc4_);
            }
         }
         if(ClickRoleHead.index == 1)
         {
            _loc4_ = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc4_)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public function getActiveFairy(param1:String) : ItemVo
      {
         var _loc4_:ItemVo = null;
         var _loc3_:BagVO = BagModelManager.getIns().fairys;
         var _loc2_:IIterator = _loc3_.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc4_ = _loc2_.next() as ItemVo;
            if(param1 == _loc4_.entityId)
            {
               return _loc4_;
            }
         }
         _loc4_ = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
         if(_loc4_)
         {
            if(param1 == _loc4_.entityId)
            {
               return _loc4_;
            }
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc4_ = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc4_)
            {
               if(param1 == _loc4_.entityId)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      private function getBodyItemVo(param1:UserVO) : ItemVo
      {
         var _loc2_:ItemVo = null;
         if(param1 && param1.equipments.fairy)
         {
            _loc2_ = param1.equipments.fairy;
         }
         return _loc2_;
      }
      
      public function getAllValue() : Object
      {
         return null;
      }
      
      public function getFairyVo(param1:int, param2:int) : FairyVo
      {
         return Unify.vo(param1 + "_" + param2) as FairyVo;
      }
      
      public function getFairyHaloVo(param1:int, param2:int) : FairyHaloVo
      {
         return Unify.vo(param1 + "_" + param2,"FairyHalo") as FairyHaloVo;
      }
      
      public function getItemVo(param1:int, param2:int = -1) : ItemVo
      {
         var _loc3_:ItemVo = null;
         if(param2 == -1)
         {
            param2 = ClickRoleHead.index;
         }
         if(param2 == 0)
         {
            _loc3_ = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
            if(_loc3_ && _loc3_.id == param1)
            {
               _loc3_.pos = 1;
            }
            else
            {
               _loc3_ = null;
            }
         }
         else if(param2 == 1)
         {
            if(_loc3_ == null)
            {
               _loc3_ = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
               if(_loc3_ && _loc3_.id == param1)
               {
                  _loc3_.pos = 2;
               }
               else
               {
                  _loc3_ = null;
               }
            }
         }
         if(_loc3_ == null)
         {
            _loc3_ = BagModelManager.getIns().fairys.getItemByIdAndIndex(param1,param2,false);
            if(_loc3_)
            {
               _loc3_.pos = -1;
            }
         }
         return _loc3_;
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
      
      public function updateFairyItemVo(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:ItemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
         if(_loc3_ && _loc3_.entityId == param1.entityId)
         {
            updateBodyItemVo({
               "e":UserModelManager.getIns().playerUserVo1.equipments,
               "v":_loc3_,
               "o":param1
            });
            _loc2_ = true;
         }
         else
         {
            _loc3_ = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
            if(_loc3_ && _loc3_.entityId == param1.entityId)
            {
               updateBodyItemVo({
                  "e":UserModelManager.getIns().playerUserVo2.equipments,
                  "v":_loc3_,
                  "o":param1
               });
               _loc2_ = true;
            }
         }
         if(_loc2_ == false)
         {
            BagModelManager.getIns().fairys.updateItemByObject(param1);
         }
      }
      
      public function addBasicValue(param1:Object) : void
      {
         var _loc2_:FairyHaloVo = getFairyHaloVo(param1.id,param1.haloLevel);
         var _loc3_:Object = {
            "subType":_loc2_.attributeT,
            "count":_loc2_.attributeV
         };
         ClickRoleHead.userVo.addBasicValue(_loc3_);
      }
      
      public function getAllHaloValue() : Object
      {
         var itemVos:Array;
         var index:int;
         var itemVo:ItemVo;
         var i:int;
         var extract:* = function(param1:int, param2:int):void
         {
            var _loc5_:int = 0;
            var _loc3_:String = null;
            var _loc4_:FairyHaloVo = null;
            _loc5_ = 1;
            while(_loc5_ <= param2)
            {
               _loc3_ = param1 + "_" + _loc5_;
               _loc4_ = Unify.vo(_loc3_,"FairyHalo") as FairyHaloVo;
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
         var iterator:IIterator = BagModelManager.getIns().fairys.iterator;
         iterator.reset();
         itemVos = [];
         index = ClickRoleHead.index;
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            if(itemVo.index == index)
            {
               itemVos.push(itemVo);
            }
         }
         itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo1);
         if(itemVo && index == 0)
         {
            itemVos.push(itemVo);
         }
         itemVo = getBodyItemVo(UserModelManager.getIns().playerUserVo2);
         if(itemVo && index == 1)
         {
            itemVos.push(itemVo);
         }
         i = 0;
         while(i < itemVos.length)
         {
            itemVo = itemVos[i];
            extract(itemVo.id,itemVo.haloLevel);
            i = i + 1;
         }
         return value;
      }
      
      public function getFairyHaloValue(param1:int, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc5_:FairyHaloVo = null;
         var _loc4_:int = 0;
         _loc6_ = 1;
         while(_loc6_ <= param2)
         {
            _loc3_ = param1 + "_" + _loc6_;
            _loc5_ = Unify.vo(_loc3_,"FairyHalo") as FairyHaloVo;
            _loc4_ += _loc5_.attributeV;
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function getHasRed(param1:FairyVo) : Boolean
      {
         var _loc7_:ItemVo = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc12_:FairyHaloVo = null;
         var _loc2_:FairyHaloVo = null;
         var _loc3_:Boolean = false;
         var _loc10_:ItemVo = null;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc9_:Vector.<ConsumeVo> = undefined;
         var _loc5_:int = 0;
         var _loc4_:ConsumeVo = null;
         if(param1)
         {
            _loc7_ = getItemVo(String(param1.id).split("_")[0]);
            _loc8_ = _loc7_ ? _loc7_.haloLevel : 0;
            _loc6_ = param1.originalId;
            _loc12_ = Unify.vo(_loc6_ + "_" + _loc8_,"FairyHalo") as FairyHaloVo;
            _loc2_ = Unify.vo(_loc6_ + "_" + (_loc8_ + 1),"FairyHalo") as FairyHaloVo;
            _loc3_ = true;
            if(_loc12_)
            {
               if(_loc2_)
               {
                  _loc10_ = _loc7_ ? _loc7_.train : null;
                  _loc13_ = _loc2_.trainMax;
                  _loc11_ = 0;
                  if(_loc10_)
                  {
                     _loc11_ = _loc10_.atk + _loc10_.critical + _loc10_.hit + _loc10_.lucky;
                  }
                  _loc3_ = _loc11_ >= _loc13_;
                  _loc9_ = ConsumeManager.getIns().getShowValues(_loc2_);
                  _loc5_ = 0;
                  while(_loc5_ < _loc9_.length)
                  {
                     _loc4_ = _loc9_[_loc5_];
                     if(_loc4_.hasItem === false)
                     {
                        _loc3_ = false;
                     }
                     _loc5_++;
                  }
               }
               else
               {
                  _loc3_ = false;
               }
            }
            return _loc3_;
         }
         return false;
      }
      
      public function updateTrainByItem(param1:ItemVo) : String
      {
         var _loc5_:int = param1.step;
         var _loc4_:ItemVo = param1.train;
         var _loc6_:FairyTrainVo = ItemVoManager.getIns().getConfigVoById(_loc5_,"FairyTrain") as FairyTrainVo;
         var _loc3_:int = _loc4_.atk + _loc4_.critical + _loc4_.hit + _loc4_.lucky;
         var _loc2_:int = _loc6_.trainMax;
         return "当前培养：" + _loc3_ + "     培养上限：" + _loc2_;
      }
   }
}

