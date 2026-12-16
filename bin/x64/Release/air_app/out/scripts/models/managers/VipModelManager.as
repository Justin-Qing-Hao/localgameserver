package models.managers
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.DataManager;
   import localfix.LocalBagCapacityUI;
   import models.vo.module.GiftBagVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.VIPIconVo;
   import models.vo.module.VIPVo;
   
   public class VipModelManager extends DataManager
   {
      
      public static const VIPMAX:int = 8;
      
      private var _vipVo:VIPVo;
      
      private var _vipExp:int;
      
      public var amuletResetCnt:int = 0;
      
      public var rewardQuestCnt:int = 0;
      
      public var dailyQuestCnt:int = 0;
      
      public var freeResurrectCnt:int = 0;
      
      public var featherResetNum:int = 0;
      
      public var freeblackMarketNum:int = 0;
      
      public var freeblackMarketNum_activity:int = 0;
      
      public function VipModelManager()
      {
         super();
      }
      
      public static function getIns() : VipModelManager
      {
         return Singleton.getIns(VipModelManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1)
         {
            _vipVo = getVIPVoById(param1.level);
            _vipExp = param1.exp;
         }
         LocalBagCapacityUI.pets();
      }
      
      public function setVipCount(param1:Object) : void
      {
         setData(param1,"amuletResetCnt");
         setData(param1,"rewardQuestCnt");
         setData(param1,"dailyQuestCnt");
         setData(param1,"freeResurrectCnt");
         setData(param1,"featherResetNum");
         setData(param1,"freeblackMarketNum");
         setData(param1,"freeblackMarketNum_activity");
      }
      
      protected function setData(param1:Object, param2:String) : void
      {
         if(param1.hasOwnProperty("everyDaySetting") && param1.everyDaySetting.hasOwnProperty(param2))
         {
            this[param2] = param1.everyDaySetting[param2];
         }
      }
      
      public function getVIPVoById(param1:int) : VIPVo
      {
         return ItemVoManager.getIns().getConfigVoById(param1,"VIP") as VIPVo;
      }
      
      public function getVIPIconVoById(param1:int) : VIPIconVo
      {
         return ItemVoManager.getIns().getConfigVoById(param1,"VIPIcon") as VIPIconVo;
      }
      
      public function setExp(param1:int) : void
      {
         _vipExp = param1;
      }
      
      public function get vipVo() : VIPVo
      {
         return _vipVo;
      }
      
      public function get vipExp() : int
      {
         return _vipExp;
      }
      
      public function get vipLevel() : int
      {
         return _vipVo == null ? 0 : _vipVo.id;
      }
      
      public function getCountByLevel(param1:String) : Number
      {
         if(param1 == "-1")
         {
            return 0;
         }
         return Number(param1.split(";")[vipLevel]);
      }
      
      public function get expValue() : Object
      {
         var _loc1_:Object = {};
         if(vipLevel >= 8)
         {
            _loc1_["text"] = vipExp;
            _loc1_["value"] = 1;
         }
         else
         {
            _loc1_["text"] = vipExp + "/" + getVIPVoById(vipLevel + 1).vipExp;
            _loc1_["value"] = vipExp / getVIPVoById(vipLevel + 1).vipExp;
         }
         return _loc1_;
      }
      
      public function get nextRemain() : int
      {
         var _loc1_:int = 0;
         if(vipLevel < 8)
         {
            _loc1_ = getVIPVoById(vipLevel + 1).vipExp - vipExp;
         }
         return _loc1_;
      }
      
      public function getNextRemainByLevel(param1:int) : int
      {
         var _loc2_:int = 0;
         if(vipLevel < 8)
         {
            _loc2_ = getVIPVoById(param1).vipExp - vipExp;
         }
         return _loc2_;
      }
      
      public function getGiftBagVoByVipLevel(param1:int) : GiftBagVo
      {
         var _loc2_:VIPVo = getVIPVoById(param1);
         return ItemVoManager.getIns().getConfigVoById(_loc2_.giftBagId,"GiftBag") as GiftBagVo;
      }
      
      public function get magicFreeResetCount() : int
      {
         return _vipVo.amuletResetNum - amuletResetCnt;
      }
      
      public function get freeFeatherResetNum() : int
      {
         return _vipVo.featherResetNum - featherResetNum;
      }
      
      public function getFreeblackMarketCount(param1:Boolean) : int
      {
         if(param1)
         {
            return _vipVo.freeblackMarketNum - freeblackMarketNum_activity;
         }
         return _vipVo.freeblackMarketNum - freeblackMarketNum;
      }
      
      override public function removeData() : void
      {
         super.removeData();
         _vipVo = null;
      }
   }
}

