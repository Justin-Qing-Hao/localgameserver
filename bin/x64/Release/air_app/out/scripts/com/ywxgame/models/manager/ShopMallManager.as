package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.HaloFacadeVo;
   import models.vo.module.HaloVo;
   import models.vo.wing.WingFacadeVo;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class ShopMallManager extends DataManager
   {
      
      public var shopLimitWeek:Object = {};
      
      public var shopLimitDay:Object = {};
      
      public var shopLimitForever:Object = {};
      
      public var mallLimitWeek:Object = {};
      
      public var mallLimitDay:Object = {};
      
      public var mallLimitForever:Object = {};
      
      public function ShopMallManager()
      {
         super();
      }
      
      public static function getIns() : ShopMallManager
      {
         return Singleton.getIns(ShopMallManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.localMall && param1.localMall["3"])
         {
            var table:Object = ItemVoManager.getIns().getConfigData("Mall");
            for(var oldKey:String in table) delete table[oldKey];
            for(var newKey:String in param1.localMall) table[newKey] = param1.localMall[newKey];
         }
         var _loc3_:Object = null;
         if(param1.hasOwnProperty("everyWeekSetting") && param1.everyWeekSetting.hasOwnProperty("shopBuyCount"))
         {
            shopLimitWeek = param1.everyWeekSetting.shopBuyCount;
         }
         if(param1.hasOwnProperty("everyDaySetting") && param1.everyDaySetting.hasOwnProperty("shopBuyCount"))
         {
            shopLimitDay = param1.everyDaySetting.shopBuyCount;
         }
         if(param1.hasOwnProperty("shop"))
         {
            if(Unify.objLength(shopLimitForever) == 0)
            {
               shopLimitForever = param1.shop;
            }
            else
            {
               for(var _loc2_:String in param1.shop)
               {
                  _loc3_ = param1.shop[_loc2_];
                  shopLimitForever[_loc2_] = _loc3_;
               }
            }
         }
         if(param1.hasOwnProperty("everyWeekSetting") && param1.everyWeekSetting.hasOwnProperty("mallBuyCount"))
         {
            mallLimitWeek = param1.everyWeekSetting.mallBuyCount;
         }
         if(param1.hasOwnProperty("everyDaySetting") && param1.everyDaySetting.hasOwnProperty("mallBuyCount"))
         {
            mallLimitDay = param1.everyDaySetting.mallBuyCount;
         }
         if(param1.hasOwnProperty("mall"))
         {
            mallLimitForever = param1.mall;
         }
      }
      
      public function getShopLimitNumById(param1:int) : int
      {
         var _loc2_:int = 0;
         if(shopLimitWeek[param1])
         {
            _loc2_ = int(shopLimitWeek[param1].buyCount);
         }
         else if(shopLimitDay[param1])
         {
            _loc2_ = int(shopLimitDay[param1].buyCount);
         }
         else if(shopLimitForever[param1])
         {
            _loc2_ = int(shopLimitForever[param1].buyCount);
         }
         return _loc2_;
      }
      
      public function getMallLimitNumById(param1:int) : int
      {
         var _loc2_:int = 0;
         if(mallLimitWeek[param1])
         {
            _loc2_ = int(mallLimitWeek[param1].buyCount);
         }
         else if(mallLimitDay[param1])
         {
            _loc2_ = int(mallLimitDay[param1].buyCount);
         }
         else if(mallLimitForever[param1])
         {
            _loc2_ = int(mallLimitForever[param1].buyCount);
         }
         return _loc2_;
      }
      
      public function isLimit(param1:Object) : Boolean
      {
         if(param1.weekPurchaseMaxNum > 0 || param1.purchaseMaxNum > 0 || param1.dayPurchaseMaxNum > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getLimitCount(param1:Object) : int
      {
         var _loc2_:int = 0;
         if(isLimit(param1))
         {
            if(param1.weekPurchaseMaxNum > 0)
            {
               _loc2_ = int(param1.weekPurchaseMaxNum) - ShopMallManager.getIns().getShopLimitNumById(param1.id);
            }
            else if(param1.purchaseMaxNum > 0)
            {
               _loc2_ = int(param1.purchaseMaxNum) - ShopMallManager.getIns().getShopLimitNumById(param1.id);
            }
            else
            {
               _loc2_ = int(param1.dayPurchaseMaxNum) - ShopMallManager.getIns().getShopLimitNumById(param1.id);
            }
         }
         return _loc2_;
      }
      
      public function getLimitCountDouble(param1:Object) : int
      {
         var _loc2_:int = 0;
         if(isLimit(param1))
         {
            if(param1.purchaseMaxNum_double > 0)
            {
               _loc2_ = int(param1.purchaseMaxNum_double) - ShopMallManager.getIns().getShopLimitNumById(param1.id);
            }
         }
         return _loc2_;
      }
      
      public function getMallLimitCount(param1:Object) : int
      {
         var _loc2_:int = 0;
         if(isLimit(param1))
         {
            if(param1.weekPurchaseMaxNum > 0)
            {
               _loc2_ = int(param1.weekPurchaseMaxNum) - ShopMallManager.getIns().getMallLimitNumById(param1.id);
            }
            else if(param1.purchaseMaxNum > 0)
            {
               _loc2_ = int(param1.purchaseMaxNum) - ShopMallManager.getIns().getMallLimitNumById(param1.id);
            }
            else
            {
               _loc2_ = int(param1.dayPurchaseMaxNum) - ShopMallManager.getIns().getMallLimitNumById(param1.id);
            }
         }
         return _loc2_;
      }
      
      private function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.alert(param1,param2);
      }
      
      public function isCanBuy(param1:Object, param2:Boolean = true) : String
      {
         var id:Number;
         var itemId:int;
         var facadeVos:Array;
         var i:int;
         var wfvo:WingFacadeVo;
         var facadeId:int;
         var hostId:int;
         var checkWing:*;
         var hfvo:HaloFacadeVo;
         var checkHalo:*;
         var hvo:HaloVo;
         var data:Object = param1;
         var showTip:Boolean = param2;
         var tip:String = "";
         var name:String = "";
         var playerInfo:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var hasNum:int = 0;
         var playerNum:int = 1;
         if(data.hasOwnProperty("type_name"))
         {
            if(data.type_name == "wing")
            {
               id = Number(data.type_value);
               if(id > 0 && WingManager.getIns().getWingItemVo(id) == null)
               {
                  name = TipsManager.black(Unify.vo(id + "_1","Wing").name);
                  tip = Unify.tip(770,name);
               }
               if(tip === "")
               {
                  itemId = int(data.sell_subType);
                  facadeVos = Unify.vos("WingFacade");
                  i = 0;
                  while(i < facadeVos.length)
                  {
                     wfvo = facadeVos[i];
                     if(wfvo.consume_subType === itemId)
                     {
                        checkWing = function(param1:*):void
                        {
                           if(param1 && param1.facades[facadeId])
                           {
                              hasNum = hasNum + 1;
                           }
                        };
                        facadeId = wfvo.id;
                        hostId = wfvo.wingId;
                        checkWing(BagModelManager.getIns().wings.getItemById(hostId,false));
                        checkWing(playerInfo.p1.equipments.wing);
                        if(playerInfo.p2)
                        {
                           checkWing(playerInfo.p2.equipments.wing);
                        }
                        break;
                     }
                     i = i + 1;
                  }
                  if(hasNum >= playerNum)
                  {
                     showTip && alert(0,"你已经拥有该翅膀皮肤，请勿多次购买！");
                     tip = "noBuy";
                  }
               }
            }
            else if(data.type_name == "halo")
            {
               id = Number(data.type_value);
               if(tip === "")
               {
                  itemId = int(data.sell_subType);
                  facadeVos = Unify.vos("HaloFacade");
                  i = 0;
                  while(i < facadeVos.length)
                  {
                     hfvo = facadeVos[i];
                     if(Number(hfvo.consume_subType) === itemId)
                     {
                        checkHalo = function(param1:*):void
                        {
                           if(param1 && param1.facades[facadeId])
                           {
                              hasNum = hasNum + 1;
                           }
                        };
                        facadeId = hfvo.id;
                        hostId = hfvo.haloId;
                        checkHalo(HaloManager.getIns().getActiveHalo(hostId));
                        break;
                     }
                     i = i + 1;
                  }
                  if(hasNum >= playerNum)
                  {
                     showTip && alert(0,"你已经拥有该光环皮肤，请勿多次购买！");
                     tip = "noBuy";
                  }
                  else
                  {
                     facadeVos = Unify.vos("Halo");
                     i = 0;
                     while(i < facadeVos.length)
                     {
                        hvo = facadeVos[i];
                        if(Number(hvo.consume_subType) == itemId)
                        {
                           if(HaloManager.getIns().getActiveHalo(hvo.id))
                           {
                              hasNum = hasNum + 1;
                              break;
                           }
                        }
                        i = i + 1;
                     }
                     if(hasNum >= playerNum)
                     {
                        showTip && alert(0,"你已经拥有该光环，请勿多次购买！");
                        tip = "noBuy";
                     }
                  }
               }
            }
            else if(data.type_name == "emoji")
            {
               id = Number(data.type_value);
               if(tip === "")
               {
                  itemId = int(data.sell_subType);
                  if(Unify.getItemNumById(itemId) > 0)
                  {
                     showTip && alert(0,"你已经拥有该表情礼包，请勿多次购买！");
                     tip = "noBuy";
                  }
                  else if(BagModelManager.getIns().emojis.getItemNumById(id) > 0)
                  {
                     showTip && alert(0,"你已经拥有该表情，请勿多次购买！");
                     tip = "noBuy";
                  }
               }
            }
         }
         return tip;
      }
   }
}

