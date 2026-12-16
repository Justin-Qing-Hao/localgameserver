package modules.double11.model
{
   import com.ywxgame.models.manager.Double11RewardManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import localfix.LocalDouble11UI;
   import models.managers.DateModelManager;
   import models.vo.module.GlobalBuyVo;
   import models.vo.module.ItemVoManager;
   import modules.shop.model.ShopProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class Double11Proxy extends ShopProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      private var globals:Array;
      
      public function Double11Proxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function getDiscountData(param1:int) : Array
      {
         if(LocalDouble11UI.isLocal())
         {
            this.globals = LocalDouble11UI.rows();
            LocalDouble11UI.load(this,this.globals,this.getDiscountDataBack);
            return this.globals;
         }
         var _loc5_:int = 0;
         var _loc4_:GlobalBuyVo = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("GlobalBuy");
         var _loc3_:Array = [];
         globals = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            if(DateModelManager.getIns().getRemainTimeByStr(_loc4_.previewTime) < 0)
            {
               if(DateModelManager.getIns().isTimeWithin(_loc4_.previewTime,_loc4_.underTime))
               {
                  if(_loc4_.type == param1)
                  {
                     if(_loc4_.roleConditions == 0 || Unify.checkRole(_loc4_.roleConditions))
                     {
                        globals.push(_loc4_);
                        _loc3_.push(_loc4_.id);
                     }
                  }
               }
            }
            _loc5_++;
         }
         DateModelManager.getIns().requestTime();
         sendMessage("scene.shopHandler.getLimitShopInfo",getDiscountDataBack,{"shopIds":_loc3_});
         return _loc2_;
      }
      
      protected function getDiscountDataBack(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:int = 0;
         var _loc7_:GlobalBuyVo = null;
         var _loc3_:Boolean = false;
         trace(param1);
         var _loc5_:Object = param1.data;
         for(var _loc6_:String in _loc5_)
         {
            _loc2_ = Number(_loc6_);
            _loc4_ = Number(_loc5_[_loc6_]);
            updateGlobalNum(_loc2_,_loc4_);
         }
         _loc8_ = 0;
         while(_loc8_ < globals.length)
         {
            _loc7_ = globals[_loc8_];
            _loc7_.orderNew = 1;
            if(_loc7_.globalBuyCount == 0)
            {
               _loc7_.orderNew = 2;
            }
            else
            {
               _loc3_ = DateModelManager.getIns().isTimeWithin(_loc7_.shelfTime,_loc7_.underTime);
               if(_loc3_)
               {
                  _loc7_.orderNew = 0;
               }
            }
            _loc7_.remainCountOrder = ShopMallManager.getIns().getLimitCount(_loc7_) == 0 ? 1 : 0;
            _loc8_++;
         }
         Unify.arraySortByParams(globals,["orderNew","remainCountOrder","order"]);
         facade.sendNotification("UPDATE_DISCOUNT",globals);
      }
      
      private function updateGlobalNum(param1:Number, param2:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GlobalBuyVo = null;
         _loc4_ = 0;
         while(_loc4_ < globals.length)
         {
            _loc3_ = globals[_loc4_];
            if(_loc3_.id == param1)
            {
               _loc3_.globalBuyCount = param2;
            }
            _loc4_++;
         }
      }
      
      public function getRewardList(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.advance",getRewardListBack,param1);
      }
      
      private function getRewardListBack(param1:Object) : void
      {
      }
      
      public function buyLimit(param1:Object) : void
      {
         var data:Object;
         var vo:GlobalBuyVo;
         var count:int;
         var money:int;
         var onSure:*;
         if(LocalDouble11UI.isLocal())
         {
            LocalDouble11UI.buy(this,param1,this.buyLimitBack);
            return;
         }
         data = param1;
         onSure = function(param1:MoonEvent = null):void
         {
            sendMessage("scene.shopHandler.buyGlobalLimitShop",buyLimitBack,data);
         };
         vo = ItemVoManager.getIns().getConfigVoById(data.shopId,"GlobalBuy") as GlobalBuyVo;
         count = int(data.count);
         money = Number(vo.consume_count) * count;
         if(vo.consume_subType == "ticket")
         {
            againSure(0,TipsManager.buy(money,"点券",count,vo.name),true).backFunction = onSure;
         }
         else if(vo.consume_subType == "yuanbao")
         {
            againSure(0,TipsManager.buy(money,"元宝",count,vo.name)).backFunction = onSure;
         }
         else
         {
            onSure();
         }
      }
      
      protected function buyLimitBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         ShopMallManager.getIns().initData(param1);
         updateGlobalNum(param1.shopId,param1.remain);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getReward() : void
      {
         if(LocalDouble11UI.isLocal())
         {
            LocalDouble11UI.unavailable();
            return;
         }
         sendMessage("scene.activityHandler.getDouble11LoadingReward",getRewardBack,{});
      }
      
      private function getRewardBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         Double11RewardManager.getIns().initData(param1.double11LandingReward);
         facade.sendNotification("UPDATE_REWARD");
      }
   }
}

