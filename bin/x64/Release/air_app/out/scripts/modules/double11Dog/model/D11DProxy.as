package modules.double11Dog.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.vo.DoubleDogVo;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.Double11CommonVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class D11DProxy extends RequestProxy
   {
      
      public static const NAME:String = "D11DProxy";
      
      public static var doubleDogVo:DoubleDogVo;
      
      public static var commonVo:Double11CommonVo;
      
      public function D11DProxy(param1:String = null, param2:Object = null)
      {
         super("D11DProxy",param2);
      }
      
      public static function initData(param1:Object) : void
      {
         if(commonVo == null)
         {
            commonVo = ItemVoManager.getIns().getConfigVoById(1,"Double11Common") as Double11CommonVo;
         }
         var _loc2_:Object = param1.data;
         _loc2_["cnt"] = param1.cnt;
         _loc2_["yuanbao"] = param1.yuanbao;
         doubleDogVo = new DoubleDogVo();
         doubleDogVo.buildFromObject(_loc2_);
         trace(doubleDogVo);
      }
      
      public static function get isGetRewardTime() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:int = commonVo.rewardGetActivityId;
         var _loc3_:Object = Unify.vo(_loc1_,"Activity");
         return DateModelManager.getIns().isTimeWithinByObj(_loc3_);
      }
      
      public static function get hasRemain() : Boolean
      {
         var _loc6_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:DoubleDogVo = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:int = commonVo.startActivityId;
         var _loc8_:Boolean = DateModelManager.getIns().isTimeWithinByActivityId(_loc1_);
         if(_loc8_)
         {
            _loc4_ = D11DProxy.commonVo.dailyDrawNum + EveryDaySetting.getIns().addDouble11LotteryCnt - EveryDaySetting.getIns().double11LotteryCnt;
            _loc6_ = _loc4_ > 0;
            if(_loc6_ == false && isRewardGetTime == false)
            {
               _loc5_ = D11DProxy.doubleDogVo;
               _loc3_ = ItemVoManager.getIns().getConfigVosByKey("Double11Dog");
               for each(var _loc7_:Object in _loc3_)
               {
                  _loc2_ = int(D11DProxy.doubleDogVo.cloneToObject()[_loc7_.consume_subType]);
                  if(_loc2_ > 0)
                  {
                     _loc6_ = _loc5_.dogPos[_loc7_.id] == null;
                  }
               }
            }
         }
         return _loc6_;
      }
      
      public static function get isRewardGetTime() : Boolean
      {
         var _loc1_:int = commonVo.rewardGetActivityId;
         return DateModelManager.getIns().isTimeWithinByActivityId(_loc1_);
      }
      
      public static function get canGetMoney() : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         for(var _loc4_:Object in D11DProxy.doubleDogVo.dogPos)
         {
            _loc1_++;
         }
         var _loc2_:Number = Number(D11DProxy.doubleDogVo.getPoolRewardTime);
         if(isRewardGetTime)
         {
            if(_loc1_ > 0 && _loc2_ == 0)
            {
               _loc3_ = true;
            }
         }
         return _loc3_;
      }
      
      public function buy(param1:Object) : void
      {
         sendMessage("scene.shopHandler.double11Buy",buyBack,param1);
      }
      
      private function buyBack(param1:Object) : void
      {
         doubleDogVo.yuanbao = param1.yuanbao;
         updateSaveData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function active(param1:Object) : void
      {
         sendMessage("scene.activityHandler.activeDouble11Dog",activeBack,param1);
      }
      
      private function activeBack(param1:Object) : void
      {
         var _loc2_:String = null;
         updateData(param1);
         var _loc4_:Object = param1.consume[0];
         var _loc5_:Object = ItemVoManager.getIns().getConfigData("Double11Dog");
         for each(var _loc3_:Object in _loc5_)
         {
            if(_loc3_.consume_subType == _loc4_.subType)
            {
               _loc2_ = ItemVoManager.getIns().getTipReplaces(519,[_loc3_.name,_loc3_.pool_yuanbao]);
               alert(0,_loc2_);
               return;
            }
         }
      }
      
      public function keyToDog(param1:Object) : void
      {
         sendMessage("scene.activityHandler.double11Code2Dog",keyToDogBack,param1);
      }
      
      private function keyToDogBack(param1:Object) : void
      {
         updateData(param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      public function dogToKey(param1:Object) : void
      {
         sendMessage("scene.activityHandler.double11Dog2Code",dogToKeyBack,param1);
      }
      
      private function dogToKeyBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         updateData(param1);
         facade.sendNotification("OPEN_CODE",param1.cdkey);
      }
      
      public function lottery(param1:Object) : void
      {
         sendMessage("scene.activityHandler.double11Lottery",lotteryBack,param1);
      }
      
      private function lotteryBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("START_LOTTERY",param1);
      }
      
      public function lotteryOver(param1:Object) : void
      {
         updateData(param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      public function getMoney(param1:Object) : void
      {
         sendMessage("scene.activityHandler.bisectDouble11Reward",getMoneyBack,param1);
      }
      
      private function getMoneyBack(param1:Object) : void
      {
         updateSaveData(param1);
         updateData(param1);
      }
      
      private function updateData(param1:Object) : void
      {
         D11DProxy.initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      override protected function checkCDKeyBack(param1:Object) : void
      {
         super.checkCDKeyBack(param1);
         if(param1.isUsed == false)
         {
            alert(527);
         }
      }
   }
}

