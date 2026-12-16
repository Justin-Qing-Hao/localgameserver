package modules.shop.model
{
   import com.ywxgame.models.manager.PetTowerManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MysteryShopVo;
   import models.vo.module.ShopVo;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class ShopProxy extends RequestProxy
   {
      
      public static const NAME:String = "ShopProxy";
      
      private static var mysteryShopVos:Array;
      
      public static var mysteryCount:int = 0;
      
      private var _type:int;
      
      private var shopVos:Object;
      
      private var newShopVos:Array;
      
      public function ShopProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         shopVos = ItemVoManager.getIns().getConfigData("Shop");
      }
      
      public static function get remainCount() : int
      {
         var _loc1_:int = VipModelManager.getIns().getCountByLevel(CommonConfig.mysteryShopNum);
         return int(_loc1_ - mysteryCount);
      }
      
      public function set type(param1:int) : void
      {
         var _loc6_:Object = null;
         var _loc2_:ShopVo = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         if(param1 == 100)
         {
            _type = 0;
         }
         else
         {
            _type = param1;
         }
         newShopVos = [];
         var _loc3_:int = UserModelManager.getIns().getCurretPlayerInfo().p1.level;
         for(var _loc7_:String in shopVos)
         {
            _loc6_ = shopVos[_loc7_];
            if(this.showShop(_loc6_) && this.checkType(_loc6_))
            {
               if(_loc6_.shelfTime == "-1" || DateModelManager.getIns().isTimeWithin(_loc6_.shelfTime,_loc6_.underTime))
               {
                  if(_loc6_.roleConditions == 0 || checkRole(_loc6_.roleConditions))
                  {
                     if(_loc3_ >= _loc6_.showLevel)
                     {
                        if(_loc6_.type == _type)
                        {
                           _loc2_ = new ShopVo();
                           _loc2_.buildFromObject(_loc6_);
                           newShopVos.push(_loc2_);
                        }
                     }
                  }
               }
            }
         }
         _loc5_ = 0;
         while(_loc5_ < newShopVos.length)
         {
            _loc6_ = newShopVos[_loc5_];
            if(ShopMallManager.getIns().isLimit(_loc6_))
            {
               _loc4_ = ShopMallManager.getIns().getLimitCount(_loc6_);
               if(_loc4_ <= 0)
               {
                  _loc6_.order = 10000 + _loc5_;
               }
            }
            _loc5_++;
         }
         Unify.arraySortByParam(newShopVos,"order");
      }
      
      private function checkType(param1:Object) : Boolean
      {
         if(param1.type == 24)
         {
            if(param1.PetChallengeLayer == -1 || PetTowerManager.getIns().currLayer >= param1.PetChallengeLayer)
            {
               return true;
            }
            return false;
         }
         if(param1.type == 1)
         {
            if(param1.unionLevel == -1 || checkUnionLevel(param1.unionLevel))
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      private function showShop(param1:Object) : Boolean
      {
         var _loc4_:int = int(param1.visibleAfterDungeonId);
         var _loc2_:int = int(param1.hideAfterDungeonId);
         var _loc3_:int = UserModelManager.getIns().playerUserVo1.level;
         if(_loc2_ > 0 && ItemVoManager.getIns().isPassLevel(_loc2_))
         {
            return false;
         }
         if(_loc4_ > 0 && ItemVoManager.getIns().isPassLevel(_loc4_) == false)
         {
            return false;
         }
         return true;
      }
      
      private function checkRole(param1:int) : Boolean
      {
         var _loc2_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc3_:int = int(String(_loc2_).substr(3,1));
         if(param1 == _loc3_)
         {
            return true;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.charId;
            _loc3_ = int(String(_loc2_).substr(3,1));
            if(param1 == _loc3_)
            {
               return true;
            }
         }
         return false;
      }
      
      private function checkUnionLevel(param1:int) : Boolean
      {
         if(UnionManager.getIns().myUnionInfo)
         {
            return UnionManager.getIns().myUnionInfo.level >= param1;
         }
         return false;
      }
      
      public function get type() : int
      {
         return _type;
      }
      
      public function get data() : Array
      {
         return newShopVos;
      }
      
      public function buy(param1:Object) : void
      {
         var data:Object = param1;
         var sendBuy:* = function():void
         {
            var tips:String;
            var sendHandler:* = function():void
            {
               buyShop(data);
            };
            if(vo.consume_subType == "ticket")
            {
               tips = TipsManager.buy(int(vo.consume_count) * count,"点券",count,vo.name);
               againSure(0,tips,true).backFunction = sendHandler;
            }
            else
            {
               sendHandler();
            }
         };
         var vo:ShopVo = ItemVoManager.getIns().getConfigVoById(data.shopId,"Shop") as ShopVo;
         var count:int = int(data.count || 1);
         var isCanBuyTip:String = ShopMallManager.getIns().isCanBuy(vo);
         if(isCanBuyTip == "noBuy")
         {
            return;
         }
         if(isCanBuyTip == "")
         {
            sendBuy();
         }
         else
         {
            againSure(0,isCanBuyTip).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  sendBuy();
               };
            })();
         }
      }
      
      override public function buyShopBack(param1:Object) : void
      {
         super.buyShopBack(param1);
         facade.sendNotification("UPDATE_SHOP");
      }
      
      public function getMysteryShop(param1:Object = null) : void
      {
         if(getTimerCountDown("getMysteryShop",countdown).time == countdown)
         {
            sendMessage("scene.shopHandler.getMysteryShop",getMysteryShopBack,param1);
         }
         else
         {
            facade.sendNotification("UPDATE_MYSTERY",{
               "vos":mysteryShopVos,
               "count":mysteryCount
            });
         }
      }
      
      private function getMysteryShopBack(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc5_:MysteryShopVo = null;
         mysteryShopVos = [];
         mysteryCount = param1.mysteryShop.count;
         var _loc3_:Object = param1.mysteryShop.stall;
         for(var _loc4_:String in _loc3_)
         {
            _loc2_ = int(_loc3_[_loc4_]);
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"MysteryShop") as MysteryShopVo;
            mysteryShopVos.push(_loc5_);
         }
         Unify.arraySortByParam(mysteryShopVos,"stallNum");
         facade.sendNotification("UPDATE_MYSTERY",{
            "vos":mysteryShopVos,
            "count":mysteryCount
         });
      }
      
      public function buyMysteryShop(param1:Object) : void
      {
         sendMessage("scene.shopHandler.buyMysteryShop",buyMysteryShopBack,param1);
      }
      
      private function buyMysteryShopBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         getMysteryShopBack(param1);
      }
      
      public function buyMysteryNum(param1:Object = null) : void
      {
         var data:Object = param1;
         againSure(0,"是否花费" + CommonConfig.mysteryShopTicket + "点券购买5次购买次数？").backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage("scene.shopHandler.buyMysteryShopCount",buyMysteryNumBack,data);
            };
         })();
      }
      
      private function buyMysteryNumBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         getMysteryShopBack(param1);
         alert(0,"购买成功");
      }
   }
}

