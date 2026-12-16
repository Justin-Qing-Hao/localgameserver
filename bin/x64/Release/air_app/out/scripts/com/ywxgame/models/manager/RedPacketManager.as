package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.RedPacketVo;
   import models.vo.module.ShopVo;
   import modules.utils.Unify;
   
   public class RedPacketManager extends DataManager
   {
      
      public var helpVo:RedPacketVo;
      
      public var redPacket:Object;
      
      public function RedPacketManager()
      {
         super();
      }
      
      public static function getIns() : RedPacketManager
      {
         return Singleton.getIns(RedPacketManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("redPacket"))
         {
            this.redPacket = param1.redPacket || {};
         }
         if(helpVo == null)
         {
            helpVo = Unify.vo(CommonConfig.redPacketActivityId,"RedPacket");
         }
      }
      
      private function checkNum() : void
      {
         if(this.maxNum > 0)
         {
            Unify.sendNotification("UPDATE_LIGHT_EFFECT");
         }
      }
      
      public function pushRecharge(param1:Object) : void
      {
         RechargeManager.getIns().push(param1);
         this.checkNum();
      }
      
      public function pushConsume(param1:Object) : void
      {
         this.redPacket = param1;
         this.checkNum();
      }
      
      public function get minNum() : int
      {
         if(helpVo)
         {
            return helpVo.freeGiftDayNum - EveryDaySetting.getIns().redPacketFreeGiftDayNum;
         }
         return 0;
      }
      
      public function get conNum() : int
      {
         if(!redPacket)
         {
            return 0;
         }
         var _loc2_:int = int(redPacket.consumeCnt);
         var _loc3_:int = Math.floor(redPacket.consumeTicket / helpVo.consumeTicketGift);
         return int(_loc3_ - _loc2_);
      }
      
      public function get getMaxNum() : int
      {
         var _loc4_:int = int(redPacket.consumeCnt);
         var _loc3_:int = 0;
         var _loc1_:Object = RechargeManager.getIns().getDataByActivityId(redPacket.id);
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_.status == 2)
            {
               _loc3_++;
            }
         }
         return _loc4_ + _loc3_;
      }
      
      public function get recNum() : int
      {
         if(!redPacket)
         {
            return 0;
         }
         var _loc2_:Object = RechargeManager.getIns().getDataByActivityId(redPacket.id);
         var _loc1_:int = 0;
         if(helpVo.rechargeGiftDay > 0)
         {
            for each(var _loc3_:Object in _loc2_)
            {
               if(_loc3_.status != 2)
               {
                  _loc1_++;
               }
            }
         }
         return _loc1_;
      }
      
      public function get maxNum() : int
      {
         return conNum + recNum;
      }
      
      public function get hasGet() : Boolean
      {
         var _loc5_:ShopVo = null;
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:ConsumeVo = null;
         if(!helpVo)
         {
            return false;
         }
         if(helpVo.shopId > 0)
         {
            _loc5_ = Unify.vo(RedPacketManager.getIns().helpVo.shopId,"Shop");
            _loc1_ = ShopMallManager.getIns().getShopLimitNumById(_loc5_.id);
            _loc1_ = _loc5_.purchaseMaxNum - _loc1_;
            if(_loc5_.purchaseMaxNum > 0 && _loc1_ > 0)
            {
               _loc2_ = _loc5_.consume_subType.split(",");
               _loc4_ = _loc5_.consume_count.split(",");
               _loc3_ = 0;
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  _loc6_ = ConsumeManager.getIns().getConsumeVoById(_loc2_[_loc7_],_loc4_[_loc7_]);
                  if(_loc6_.hasItem)
                  {
                     _loc3_++;
                  }
                  _loc7_++;
               }
               if(_loc3_ >= _loc2_.length)
               {
                  return true;
               }
            }
         }
         return minNum + maxNum > 0;
      }
      
      public function get consumeTicket() : Number
      {
         return redPacket.consumeTicket;
      }
      
      public function get logs() : Array
      {
         var _loc2_:String = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc1_:String = null;
         var _loc3_:String = null;
         var _loc4_:Array = [];
         var _loc5_:Object = RechargeManager.getIns().getDataByActivityId(redPacket.id);
         for each(var _loc6_:Object in _loc5_)
         {
            _loc2_ = String(_loc6_.id).split("-")[2];
            _loc8_ = _loc2_.substr(0,4) + "年";
            _loc7_ = Number(_loc2_.substr(4,2)) + "月";
            _loc1_ = _loc2_.substr(6,2) + "日";
            _loc3_ = _loc8_ + _loc7_ + _loc1_ + " " + "累计充值" + _loc6_.ticket + "点券";
            _loc4_.push(_loc3_);
         }
         _loc5_ = redPacket.consumeTicketLog;
         for each(_loc6_ in _loc5_)
         {
            _loc2_ = DateModelManager.getIns().getFullDateTimeHz(_loc6_[0]);
            _loc3_ = _loc2_ + " " + "消耗" + _loc6_[1] + "点券";
            _loc4_.push(_loc3_);
         }
         return _loc4_;
      }
      
      public function getLogByTime(param1:int) : Array
      {
         var _loc3_:Number = NaN;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc9_:int = 0;
         var _loc10_:ActivityVo = Unify.vo(param1,"Activity");
         var _loc6_:Object = redPacket.consumeTicketLog;
         var _loc5_:Array = [];
         var _loc8_:Array = [];
         for each(var _loc7_:Object in _loc6_)
         {
            _loc3_ = Number(_loc7_[0]);
            if(DateModelManager.getIns().isTimeWithin(_loc10_.showShelfTime,_loc10_.showUnderTime,_loc3_))
            {
               _loc2_ = DateModelManager.getIns().getFullDateTimeHz(_loc3_);
               _loc4_ = _loc2_ + " " + "消耗" + _loc7_[1] + "点券";
               _loc8_.push({
                  "t":_loc3_,
                  "str":_loc4_
               });
            }
         }
         Unify.arraySortByParam(_loc8_,"t",true);
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc5_.push(_loc8_[_loc9_].str);
            _loc9_++;
         }
         return _loc5_;
      }
      
      public function get getRecId() : String
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = RechargeManager.getIns().getDataByActivityId(redPacket.id);
         var _loc1_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.status != 2)
            {
               _loc1_ = _loc3_.id;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function get onceOpenNum() : int
      {
         return helpVo.onceOpenNum;
      }
   }
}

