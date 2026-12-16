package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import controllers.ClickRoleHead;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.LevelBagVo;
   import models.vo.module.MakeCakeVo;
   import modules.giftBag.model.GiftBagProxy;
   import modules.utils.Unify;
   
   public class GiftBagManager extends DataManager
   {
      
      private var gift:Object = {};
      
      private var makeCake:Object = {};
      
      public function GiftBagManager()
      {
         super();
      }
      
      public static function getIns() : GiftBagManager
      {
         return Singleton.getIns(GiftBagManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("everyWeekSetting") && param1.everyWeekSetting.hasOwnProperty("gift"))
         {
            pushHandler(param1.everyWeekSetting.gift);
         }
         if(param1.hasOwnProperty("everyDaySetting") && param1.everyDaySetting.hasOwnProperty("gift"))
         {
            pushHandler(param1.everyDaySetting.gift);
         }
         if(param1.hasOwnProperty("gift"))
         {
            pushHandler(param1.gift);
         }
         makeCake = param1.makeCake || {};
         GiftBagProxy.springGiftId = Unify.vo(60,"FunctionOpen").activityId;
         GiftBagProxy.duanWuGiftId = Unify.vo(63,"FunctionOpen").activityId;
      }
      
      private function pushHandler(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            gift[_loc2_] = _loc2_;
         }
      }
      
      public function pushGiftId(param1:*) : void
      {
         gift[param1] = param1;
      }
      
      public function hasGiftById(param1:*) : Boolean
      {
         return gift[param1];
      }
      
      public function get makeCakeData() : Object
      {
         return makeCake;
      }
      
      public function get hasZm5Year3Prop() : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:Array = null;
         var _loc8_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc4_:ConsumeVo = null;
         var _loc1_:int = int(makeCake.id || Number(DateModelManager.getIns().getLocalDate().fullYear + "01"));
         var _loc7_:int = int(makeCake.status || 0);
         if(_loc7_ == 2)
         {
            _loc1_ += 1;
         }
         var _loc11_:MakeCakeVo = Unify.vo(_loc1_,"MakeCake");
         var _loc6_:int = int(makeCake.isEnd || 0);
         if(_loc11_ && _loc6_ == 0)
         {
            _loc3_ = true;
            _loc2_ = _loc11_.consume_subType.split(",");
            _loc8_ = _loc11_.consume_count.split(",");
            _loc10_ = 0;
            while(_loc10_ < _loc2_.length)
            {
               _loc9_ = Number(_loc2_[_loc10_]);
               _loc5_ = Number(_loc8_[_loc10_]);
               if(_loc9_ > 0)
               {
                  _loc4_ = ConsumeManager.getIns().getConsumeVoById(_loc9_,_loc5_);
                  if(_loc4_.hasItem == false)
                  {
                     _loc3_ = false;
                  }
               }
               _loc10_++;
            }
         }
         return _loc3_;
      }
      
      public function get hasZm5Year3Reward() : Boolean
      {
         var _loc1_:int = int(makeCake.id || 0);
         var _loc2_:int = int(makeCake.status || 0);
         return _loc2_ == 1;
      }
      
      public function get getAllZm5Year3Reward() : Boolean
      {
         var _loc1_:int = int(makeCake.id || 0);
         var _loc3_:int = int(makeCake.status || 0);
         var _loc2_:int = int(makeCake.isEnd || 0);
         return _loc2_ == 1 && _loc3_ == 2;
      }
      
      public function get hasLevelBagReward() : Boolean
      {
         var _loc4_:Array = null;
         var _loc3_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc6_:int = 0;
         var _loc5_:LevelBagVo = null;
         var _loc2_:Boolean = false;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc4_ = Unify.vos("LevelBag");
            _loc3_ = FightPowerManager.getIns().bestHeightFight;
            _loc1_ = ClickRoleHead.userVo.level;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc6_];
               _loc2_ = !!gift["lvbag_" + _loc5_.id];
               if(!_loc2_)
               {
                  if(_loc3_ >= _loc5_.rolePower && _loc1_ >= _loc5_.id)
                  {
                     return true;
                  }
               }
               _loc6_++;
            }
         }
         return false;
      }
      
      public function get levelBagGetAllReward() : Boolean
      {
         var _loc6_:Array = null;
         var _loc4_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:LevelBagVo = null;
         var _loc2_:Boolean = false;
         var _loc5_:Boolean = false;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc6_ = Unify.vos("LevelBag");
            _loc4_ = FightPowerManager.getIns().bestHeightFight;
            _loc1_ = ClickRoleHead.userVo.level;
            _loc3_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc7_ = _loc6_[_loc8_];
               _loc2_ = !!gift["lvbag_" + _loc7_.id];
               if(_loc2_)
               {
                  _loc3_++;
               }
               _loc8_++;
            }
            _loc5_ = _loc3_ == _loc6_.length;
         }
         return _loc5_;
      }
      
      override public function removeData() : void
      {
         super.removeData();
         gift = {};
         makeCake = {};
      }
   }
}

