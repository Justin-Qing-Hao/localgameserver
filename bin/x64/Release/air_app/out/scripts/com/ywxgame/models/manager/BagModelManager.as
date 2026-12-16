package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.Singleton;
   import localfix.LocalBagCapacityUI;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import modules.utils.Unify;
   
   public class BagModelManager extends Singleton
   {
      
      private var equipsBag:BagVO;
      
      private var fashionsBag:BagVO;
      
      private var wingBag:BagVO;
      
      private var fairyBag:BagVO;
      
      private var magicweaponsBag:BagVO;
      
      private var featherBag:BagVO;
      
      private var titleBag:BagVO;
      
      private var itemsBag:BagVO;
      
      private var cardItemBag:BagVO;
      
      private var cardBag:BagVO;
      
      private var warehouseBag:BagVO;
      
      private var superWarehouseBag:BagVO;
      
      private var runeBag:BagVO;
      
      private var formationFlagBag:BagVO;
      
      private var weaponSpiritBag:BagVO;
      
      private var emojiBag:BagVO;
      
      private var commonItemsBag:BagVO = new BagVO();
      
      private var useItemsBag:BagVO = new BagVO();
      
      private var warehouseCommonBag:BagVO;
      
      private var warehouseUseBag:BagVO;
      
      private var superWarehouseCommonBag:BagVO;
      
      private var superWarehouseUseBag:BagVO;
      
      private var petElfBag:BagVO;
      
      private var petBtlTianFuBag:BagVO;
      
      private var petBtlFuLuBag:BagVO;
      
      private var currentBag:BagVO;
      
      private var _type:String;
      
      public function BagModelManager()
      {
         super();
      }
      
      public static function getIns() : BagModelManager
      {
         return Singleton.getIns(BagModelManager);
      }
      
      public function initData(param1:Object) : void
      {
         param1 = LocalBagCapacityUI.normalize(param1);
         equipsBag = new BagVO();
         fashionsBag = new BagVO();
         wingBag = new BagVO();
         fairyBag = new BagVO();
         magicweaponsBag = new BagVO();
         featherBag = new BagVO();
         titleBag = new BagVO();
         itemsBag = new BagVO();
         commonItemsBag = new BagVO();
         useItemsBag = new BagVO();
         cardBag = new BagVO();
         cardItemBag = new BagVO();
         warehouseBag = new BagVO();
         superWarehouseBag = new BagVO();
         warehouseCommonBag = new BagVO();
         warehouseUseBag = new BagVO();
         superWarehouseCommonBag = new BagVO();
         superWarehouseUseBag = new BagVO();
         runeBag = new BagVO();
         formationFlagBag = new BagVO();
         petElfBag = new BagVO();
         petBtlTianFuBag = new BagVO();
         petBtlFuLuBag = new BagVO();
         weaponSpiritBag = new BagVO();
         emojiBag = new BagVO();
         equipsBag.buildFromObject(param1.equip);
         fashionsBag.buildFromObject(param1.fashion);
         itemsBag.buildFromObject(param1.item);
         titleBag.buildFromObject(param1.title);
         magicweaponsBag.buildFromObject(param1.magicWeapon);
         cardBag.buildFromObject(param1.card);
         cardItemBag.buildFromObject(param1.cardItem);
         featherBag.buildFromObject(param1.feather);
         wingBag.buildFromObject(param1.wing);
         fairyBag.buildFromObject(param1.fairy);
         warehouseBag.buildFromObject(param1.warehouseItem);
         superWarehouseBag.buildFromObject(param1.superWareHouseItem);
         runeBag.buildFromObject(param1.rune);
         formationFlagBag.buildFromObject(param1.formationFlag);
         petElfBag.buildFromObject(param1.petElf);
         petBtlTianFuBag.buildFromObject(param1.petBtlTianFu);
         petBtlFuLuBag.buildFromObject(param1.petBtlFuLu);
         weaponSpiritBag.buildFromObject(param1.weaponSpirit || {});
         emojiBag.buildFromObject(param1.emoji || {});
         initItemBag();
         useItemsBag.Sort();
         commonItemsBag.Sort();
         warehouseUseBag.Sort();
         warehouseCommonBag.Sort();
         superWarehouseUseBag.Sort();
         superWarehouseCommonBag.Sort();
         equipsBag.itemMax = param1.equipBagMax;
         fashionsBag.itemMax = param1.fashionBagMax;
         commonItemsBag.itemMax = param1.itemBagMax;
         useItemsBag.itemMax = param1.consumablesBagMax;
         featherBag.itemMax = param1.featherBagMax;
         magicweaponsBag.itemMax = 999;
         warehouseCommonBag.itemMax = param1.itemWarehouseMax;
         warehouseUseBag.itemMax = param1.consumablesWarehouseMax;
         superWarehouseCommonBag.itemMax = param1.superWareHouseItemBagMax;
         superWarehouseUseBag.itemMax = param1.superWareHouseConsumablesBagMax;
         runeBag.itemMax = param1.runeBagMax;
         formationFlagBag.itemMax = param1.formationFlagBagMax;
         petElfBag.itemMax = param1.petElfBagMax;
         setBaoZhuLevel(Unify.player.p1);
         if(Unify.hasP2)
         {
            setBaoZhuLevel(Unify.player.p2);
         }
         LocalBagCapacityUI.restore(this);
      }
      
      private function initItemBag() : void
      {
         var _loc2_:ItemVo = null;
         var _loc1_:IIterator = itemsBag.iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as ItemVo;
            if(getIsConsumeItem(_loc2_))
            {
               useItemsBag.addItem(_loc2_,false);
            }
            else
            {
               commonItemsBag.addItem(_loc2_,false);
            }
         }
         _loc1_ = warehouseBag.iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as ItemVo;
            if(getIsConsumeItem(_loc2_))
            {
               warehouseUseBag.addItem(_loc2_,false);
            }
            else
            {
               warehouseCommonBag.addItem(_loc2_,false);
            }
         }
         _loc1_ = superWarehouseBag.iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as ItemVo;
            if(getIsConsumeItem(_loc2_))
            {
               superWarehouseUseBag.addItem(_loc2_,false);
            }
            else
            {
               superWarehouseCommonBag.addItem(_loc2_,false);
            }
         }
      }
      
      public function getIsConsumeItem(param1:ItemVo) : Boolean
      {
         if(param1)
         {
            if(param1.id > 0)
            {
               var _loc2_:ItemVoManager = ItemVoManager.getIns();
               if(_loc2_.getPropConfigName(param1.id) == "Prop")
               {
                  var _loc3_:PropVo = _loc2_.getPropVoById(param1.id);
                  if(_loc3_)
                  {
                     param1.isConsume = _loc3_.isConsume;
                  }
               }
               return param1.isConsume == 1;
            }
         }
         return false;
      }
      
      public function getIsConsumeItemById(param1:int) : Boolean
      {
         if(param1 > 0)
         {
            var _loc2_:ItemVoManager = ItemVoManager.getIns();
            if(_loc2_.getPropConfigName(param1) == "Prop")
            {
               var _loc3_:PropVo = _loc2_.getPropVoById(param1);
               if(_loc3_)
               {
                  return _loc3_.isConsume == 1;
               }
            }
         }
         return false;
      }
      
      public function get type() : String
      {
         return _type;
      }
      
      public function set type(param1:String) : void
      {
         _type = param1;
         switch(param1)
         {
            case "equipment":
               currentBag = equipsBag;
               break;
            case "item common":
               currentBag = commonItemsBag;
               break;
            case "item use":
               currentBag = useItemsBag;
               break;
            case "item":
               currentBag = itemsBag;
               break;
            case "fashion":
               currentBag = fashionsBag;
               break;
            case "amulet":
               currentBag = magicweaponsBag;
               break;
            case "wing":
               currentBag = wingBag;
               break;
            case "fairy":
               currentBag = fairyBag;
               break;
            case "feather":
               currentBag = featherBag;
               break;
            case "title":
               currentBag = titleBag;
               break;
            case "card":
               currentBag = cardBag;
               break;
            case "ITEM_CARD":
               currentBag = cardItemBag;
               break;
            case "item common wh":
               currentBag = warehouseCommonBag;
               break;
            case "item use wh":
               currentBag = warehouseUseBag;
               break;
            case "item common wh spuer":
               currentBag = superWarehouseCommonBag;
               break;
            case "item use wh spuer":
               currentBag = superWarehouseUseBag;
               break;
            case "rune":
               currentBag = runeBag;
               break;
            case "formationFlag":
               currentBag = formationFlagBag;
               break;
            case "petElf":
               currentBag = petElfBag;
               break;
            case "petBtlFuLu":
               currentBag = petBtlFuLuBag;
               break;
            case "petBtlTianFu":
               currentBag = petBtlTianFuBag;
               break;
            case "weaponSpirit":
               currentBag = weaponSpiritBag;
               break;
            case "emoji":
               currentBag = emojiBag;
         }
      }
      
      public function get currIsEquipBag() : Boolean
      {
         return currentBag == equipsBag;
      }
      
      public function get currIsFashionBag() : Boolean
      {
         return currentBag == fashionsBag;
      }
      
      public function get iterator() : IIterator
      {
         return currentBag.iterator;
      }
      
      public function addItem(param1:ItemVo) : void
      {
         currentBag.addItem(param1);
         if(currentIsItemsBagAdd(param1))
         {
            itemsBag.addItem(param1);
         }
      }
      
      public function removeItem(param1:ItemVo) : ItemVo
      {
         var _loc2_:ItemVo = currentBag.removeItem(param1);
         if(currentIsItemsBagRemove(param1))
         {
            itemsBag.removeItem(param1);
         }
         return _loc2_;
      }
      
      public function updateItemByObject(param1:Object) : void
      {
         currentBag.updateItemByObject(param1);
      }
      
      public function addItemById(param1:int, param2:int = 1) : void
      {
         currentBag.addItemById(param1,param2);
      }
      
      public function removeItemById(param1:int, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = currentBag.removeItemById(param1,param2);
         if(currentIsItemsBagRemove(_loc3_))
         {
            itemsBag.removeItemById(param1,param2);
         }
         return _loc3_;
      }
      
      public function removeItemByEntityId(param1:String, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = currentBag.removeItemByEntityId(param1,param2);
         if(currentIsItemsBagRemove(_loc3_))
         {
            itemsBag.removeItemByEntityId(param1,param2);
         }
         return _loc3_;
      }
      
      public function getItemById(param1:int) : ItemVo
      {
         return currentBag.getItemById(param1);
      }
      
      public function getItemNumById(param1:int) : int
      {
         return currentBag.getItemNumById(param1);
      }
      
      public function getItemByEntityId(param1:String, param2:Boolean = true) : ItemVo
      {
         return currentBag.getItemByEntityId(param1,param2);
      }
      
      public function getItemVoIndex(param1:int) : ItemVo
      {
         return currentBag.getItemVoIndex(param1);
      }
      
      public function getItemVoByIndexPropSubType(param1:int, param2:int = -1) : ItemVo
      {
         var _loc4_:ItemVo = null;
         var _loc3_:PropVo = null;
         if(param2 > 0)
         {
            _loc4_ = currentBag.getItemVoIndex(param1);
            if(_loc4_)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc4_.id) as PropVo;
               if(!_loc3_)
               {
                  return _loc4_;
               }
               if(_loc3_.propSubType == param2)
               {
                  return _loc4_;
               }
            }
            return null;
         }
         return currentBag.getItemVoIndex(param1);
      }
      
      public function addItemByObj(param1:Object) : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         this.type = param1.type;
         if(this.type == "item")
         {
            if(_loc2_.isConsume == 0)
            {
               this.type = "item common";
            }
            else if(_loc2_.isConsume == 1)
            {
               this.type = "item use";
            }
            else if(_loc2_.isConsume == 2)
            {
               this.type = "ITEM_CARD";
            }
         }
         currentBag.addItem(_loc2_);
         if(currentIsItemsBagAdd(_loc2_))
         {
            itemsBag.addItem(_loc2_);
         }
      }
      
      public function removeItemByObj(param1:Object) : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         this.type = param1.type;
         if(this.type == "item")
         {
            if(getIsConsumeItem(_loc2_))
            {
               this.type = "item use";
            }
            else
            {
               this.type = "item common";
            }
         }
         currentBag.removeItem(_loc2_);
         if(currentIsItemsBagRemove(_loc2_))
         {
            itemsBag.removeItem(_loc2_);
         }
      }
      
      private function currentIsItemsBagRemove(param1:ItemVo) : Boolean
      {
         var _loc2_:Object = null;
         if(currentBag == useItemsBag || currentBag == commonItemsBag)
         {
            _loc2_ = currentBag.getItemById(param1.id);
            if(_loc2_ == null)
            {
               return true;
            }
         }
         return false;
      }
      
      private function currentIsItemsBagAdd(param1:ItemVo) : Boolean
      {
         var _loc2_:Object = null;
         if(currentBag == useItemsBag || currentBag == commonItemsBag)
         {
            _loc2_ = itemsBag.getItemById(param1.id);
            if(_loc2_ == null)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get itemMax() : int
      {
         return currentBag.itemMax;
      }
      
      public function get itemNum() : int
      {
         return currentBag.itemNum;
      }
      
      public function get hasEmptyNum() : int
      {
         return currentBag.hasEmptyNum;
      }
      
      public function getIsItemUseBgFull() : Boolean
      {
         type = "item use";
         return hasEmptyNum == 0;
      }
      
      public function getIsItemCommonBgFull() : Boolean
      {
         type = "item common";
         return hasEmptyNum == 0;
      }
      
      public function getHasItemById(param1:Number) : Boolean
      {
         var _loc2_:PropVo = ItemVoManager.getIns().getConfigVoById(param1,"Prop") as PropVo;
         if(_loc2_.isConsume == 1)
         {
            type = "item use";
         }
         else
         {
            type = "item common";
         }
         return currentBag.getHasItemById(param1);
      }
      
      public function getHasItemOrHasEmptyById(param1:Number) : Boolean
      {
         var _loc2_:Boolean = getHasItemById(param1);
         if(_loc2_ == false)
         {
            _loc2_ = currentBag.hasEmptyNum > 0;
         }
         return _loc2_;
      }
      
      public function getIsEquipBgFull() : Boolean
      {
         type = "equipment";
         return hasEmptyNum == 0;
      }
      
      public function getIsFeatherBgFull() : Boolean
      {
         type = "feather";
         return hasEmptyNum == 0;
      }
      
      public function getIsRuneBgFull() : Boolean
      {
         type = "rune";
         return hasEmptyNum == 0;
      }
      
      public function getUseItemVoById(param1:int) : ItemVo
      {
         var _loc2_:ItemVo = useItemsBag.getItemById(param1);
         if(_loc2_ == null)
         {
            _loc2_ = commonItemsBag.getItemById(param1);
         }
         return _loc2_;
      }
      
      public function setItemCount(param1:int, param2:int) : void
      {
         itemsBag.setItemCount(param1,param2);
         var _loc3_:ItemVo = itemsBag.getItemById(param1);
         if(_loc3_ == null)
         {
            useItemsBag.removeNoEnteyItemById(param1);
            commonItemsBag.removeNoEnteyItemById(param1);
         }
      }
      
      public function getUseItemNumById(param1:int) : Number
      {
         var _loc2_:Number = useItemsBag.getItemNumById(param1);
         if(_loc2_ == 0)
         {
            _loc2_ = commonItemsBag.getItemNumById(param1);
         }
         return _loc2_;
      }
      
      public function get magicweapons() : BagVO
      {
         return magicweaponsBag;
      }
      
      public function get equips() : BagVO
      {
         return equipsBag;
      }
      
      public function get fashions() : BagVO
      {
         return fashionsBag;
      }
      
      public function get cards() : BagVO
      {
         return cardBag;
      }
      
      public function get cardItems() : BagVO
      {
         return cardItemBag;
      }
      
      public function get wings() : BagVO
      {
         return wingBag;
      }
      
      public function get titles() : BagVO
      {
         return titleBag;
      }
      
      public function get fairys() : BagVO
      {
         return fairyBag;
      }
      
      public function get feathers() : BagVO
      {
         return featherBag;
      }
      
      public function get useItems() : BagVO
      {
         return useItemsBag;
      }
      
      public function get commonItems() : BagVO
      {
         return commonItemsBag;
      }
      
      public function get warehouseCommons() : BagVO
      {
         return warehouseCommonBag;
      }
      
      public function get warehouseUses() : BagVO
      {
         return warehouseUseBag;
      }
      
      public function get superWarehouseCommons() : BagVO
      {
         return superWarehouseCommonBag;
      }
      
      public function get superWarehouseUses() : BagVO
      {
         return superWarehouseUseBag;
      }
      
      public function get runes() : BagVO
      {
         return runeBag;
      }
      
      public function get formationFlags() : BagVO
      {
         return formationFlagBag;
      }
      
      public function get petElfs() : BagVO
      {
         return petElfBag;
      }
      
      public function get petBtlTianFus() : BagVO
      {
         return petBtlTianFuBag;
      }
      
      public function get petBtlFuLus() : BagVO
      {
         return petBtlFuLuBag;
      }
      
      public function get weaponSpirits() : BagVO
      {
         return weaponSpiritBag;
      }
      
      public function get emojis() : BagVO
      {
         return emojiBag;
      }
      
      public function updateBagItemMax(param1:*) : void
      {
         param1 = LocalBagCapacityUI.expansion(param1);
         switch(param1.type)
         {
            case 1:
               type = "equipment";
               break;
            case 2:
               type = "item common";
               break;
            case 3:
               type = "item use";
               break;
            case 4:
               type = "fashion";
               break;
            case 5:
               type = "item common wh";
               break;
            case 6:
               type = "item use wh";
               break;
            case 7:
               type = "feather";
               break;
            case 8:
               type = "rune";
               break;
            case 9:
               type = "formationFlag";
               break;
            case 10:
               type = "petElf";
         }
         currentBag.itemMax = param1.newMax;
      }
      
      public function getBagEmpty(param1:*) : int
      {
         switch(param1)
         {
            case "equipment":
               return equipsBag.hasEmptyNum;
            case "item common":
               return commonItemsBag.hasEmptyNum;
            case "item use":
               return useItemsBag.hasEmptyNum;
            case "fashion":
               return fashionsBag.hasEmptyNum;
            default:
               return 0;
         }
      }
      
      public function getUseItemEmptyCount(param1:Array) : Number
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PropVo = null;
         var _loc3_:int = int(param1.length);
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc2_ = int(param1[_loc6_]);
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_) as PropVo;
            if(_loc4_ && _loc4_.isConsume == 1)
            {
               if(getUseItemNumById(_loc2_) == 0)
               {
                  _loc5_++;
               }
            }
            _loc6_++;
         }
         return _loc5_ - useItems.hasEmptyNum;
      }
      
      public function getCommonItemEmptyCount(param1:Array) : Number
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PropVo = null;
         var _loc3_:int = int(param1.length);
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc2_ = int(param1[_loc6_]);
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_) as PropVo;
            if(_loc4_ && _loc4_.isConsume == 0)
            {
               if(getUseItemNumById(_loc2_) == 0)
               {
                  _loc5_++;
               }
            }
            _loc6_++;
         }
         return _loc5_ - commonItems.hasEmptyNum;
      }
      
      public function getFeatherEmptyCount(param1:Array) : Number
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:FeatherVo = null;
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc2_ = int(param1[_loc6_]);
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc2_) as FeatherVo;
            if(_loc5_)
            {
               _loc4_++;
            }
            _loc6_++;
         }
         return _loc4_ - feathers.hasEmptyNum;
      }
      
      public function get featherEmptyNum() : int
      {
         return feathers.hasEmptyNum;
      }
      
      public function get equimptEmptyNum() : int
      {
         return equips.hasEmptyNum;
      }
      
      public function checkCommonHasEmpty(param1:int) : Boolean
      {
         return commonItems.hasEmptyNum >= param1;
      }
      
      public function getHasEmptyByItemIds(param1:Array) : String
      {
         var _loc5_:int = getUseItemEmptyCount(param1);
         var _loc4_:int = getCommonItemEmptyCount(param1);
         var _loc3_:String = "";
         var _loc2_:int = 0;
         if(_loc5_ > 0)
         {
            _loc2_ = _loc5_ + useItems.hasEmptyNum;
            _loc3_ += ItemVoManager.getIns().getTipReplace(419,_loc2_) + " ";
         }
         if(_loc4_ > 0)
         {
            _loc2_ = _loc4_ + commonItems.hasEmptyNum;
            _loc3_ += ItemVoManager.getIns().getTipReplace(420,_loc2_);
         }
         return _loc3_;
      }
      
      public function removeItemBagItem(param1:ItemVo, param2:Boolean = true) : void
      {
         if(getIsConsumeItem(param1))
         {
            useItemsBag.removeItem(param1);
         }
         else
         {
            commonItemsBag.removeItem(param1);
         }
         param2 && itemsBag.removeItem(param1);
      }
      
      public function addItemBagItem(param1:ItemVo) : void
      {
         if(getIsConsumeItem(param1))
         {
            useItemsBag.addItem(param1);
         }
         else
         {
            commonItemsBag.addItem(param1);
         }
         if(!itemsBag.getHasItemById(param1.id))
         {
            itemsBag.addItem(param1);
         }
      }
      
      public function getMagicweaponByEntityId(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = null;
         var _loc3_:ItemVo = magicweapons.getItemByEntityId(param1);
         if(!_loc3_)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.equipments.amulet;
            if(_loc2_ && _loc2_.entityId == param1)
            {
               _loc3_ = _loc2_;
            }
            if(!_loc3_ && Unify.hasP2)
            {
               _loc2_ = UserModelManager.getIns().playerUserVo2.equipments.amulet;
               if(_loc2_ && _loc2_.entityId == param1)
               {
                  _loc3_ = _loc2_;
               }
            }
         }
         return _loc3_;
      }
      
      public function getMagicweaponById(param1:Number) : ItemVo
      {
         var value:ItemVo;
         var arr:Array;
         var itemVo:ItemVo;
         var temp:ItemVo;
         var userVo:UserVO;
         var id:Number = param1;
         var lvl:* = function(param1:ItemVo):int
         {
            return param1.configVo.order * 10 + param1.level;
         };
         var iterator:IIterator = magicweapons.iterator;
         iterator.reset();
         arr = [];
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            if(itemVo.configVo.originalId == id)
            {
               arr.push(itemVo);
            }
         }
         if(arr.length == 1)
         {
            value = arr[0];
         }
         else if(arr.length == 2)
         {
            value = lvl(arr[0]) > lvl(arr[1]) ? arr[0] : arr[1];
         }
         userVo = UserModelManager.getIns().playerUserVo1;
         if(userVo.equipments.amulet)
         {
            if(userVo.equipments.amulet.configVo.originalId == id)
            {
               temp = userVo.equipments.amulet;
               if(value == null)
               {
                  value = temp;
               }
               else
               {
                  value = lvl(temp) > lvl(value) ? temp : value;
               }
            }
         }
         userVo = UserModelManager.getIns().playerUserVo2;
         if(userVo && userVo.equipments.amulet)
         {
            if(userVo.equipments.amulet.configVo.originalId == id)
            {
               temp = userVo.equipments.amulet;
               if(value == null)
               {
                  value = temp;
               }
               else
               {
                  value = lvl(temp) > lvl(value) ? temp : value;
               }
            }
         }
         return value;
      }
      
      public function setCurrentBag(param1:BagVO) : void
      {
         this.currentBag = param1;
      }
      
      public function setBaoZhuLevel(param1:UserVO) : void
      {
         var _loc2_:ItemVo = null;
         var _loc3_:FashionVo = null;
         var _loc5_:int = 0;
         if(!param1)
         {
            return;
         }
         _loc5_ = Unify.getRoleFrame(param1.charId);
         var _loc4_:IIterator = BagModelManager.getIns().fashions.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc2_ = _loc4_.next() as ItemVo;
            if(_loc2_)
            {
               _loc3_ = Unify.vo(_loc2_.id,"Fashion");
               if(_loc3_ && _loc3_.roleConditions == _loc5_)
               {
                  if(param1.baoZhu)
                  {
                     _loc2_.setBaoZhuLevel(int(param1.baoZhu.lv) || 0);
                  }
               }
            }
         }
      }
   }
}

