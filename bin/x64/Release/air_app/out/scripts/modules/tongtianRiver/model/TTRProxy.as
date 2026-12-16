package modules.tongtianRiver.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.TTRManager;
   import com.ywxgame.models.vo.tongtianRiver.TTRHireVo;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class TTRProxy extends RequestProxy
   {
      
      public static const NAME:String = "TTRProxy";
      
      private var clearTime:Number = 0;
      
      public function TTRProxy(param1:String = null, param2:Object = null)
      {
         super("TTRProxy",param2);
      }
      
      public function getEscortList(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.getEscortList",getEscortListBack,param1);
      }
      
      private function getEscortListBack(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc9_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:Number = NaN;
         GameData.serverTime = param1.serverTime;
         var _loc8_:Array = [];
         var _loc4_:Array = param1.list;
         var _loc13_:Number = UserModelManager.getIns().playerUserVo1.level;
         var _loc6_:Number = FightPowerManager.getIns().p1CurrentFight;
         var _loc11_:Number = TTRManager.getIns().commonVo.robPower;
         var _loc7_:Number = TTRManager.getIns().commonVo.robLevel;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = JSON.parse(_loc4_[_loc5_]);
            _loc9_ = Number(_loc3_.userdata.level);
            _loc12_ = Number(_loc3_.userdata.fightPower);
            _loc10_ = Math.abs(_loc13_ - _loc9_);
            _loc2_ = _loc6_ < _loc12_ ? _loc6_ / _loc12_ : _loc12_ / _loc6_;
            if(!Unify.uidIsMySelf(_loc3_.uid))
            {
               if(_loc8_.length < 30)
               {
                  if(_loc10_ <= _loc7_ && _loc2_ >= _loc11_)
                  {
                     _loc8_.push(_loc3_);
                  }
               }
            }
            _loc5_++;
         }
         if(TTRManager.getIns().escortData)
         {
            _loc3_ = TTRManager.getIns().escortData.cloneToObject();
            _loc3_["userdata"] = TTRManager.getIns().escortData.userDataVo.cloneToObject();
            _loc8_.push(_loc3_);
         }
         TTRManager.getIns().setShipsData(_loc8_);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function getReward(param1:Object) : void
      {
         this.createrTimeEvent();
         sendMessage("scene.tongtianHandler.getReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         this.updateData(param1);
      }
      
      public function removeCd(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.finishNow",removeCdBack,param1);
      }
      
      private function removeCdBack(param1:Object) : void
      {
         this.updateData(param1);
         TTRManager.getIns().removeMyShipData();
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_LIST");
         facade.sendNotification("UPDATE_CD");
      }
      
      public function getLog(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.getLog",getLogBack,param1);
      }
      
      private function getLogBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("LOG_LIST",param1);
      }
      
      public function escort(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.escort",escortBack,param1);
      }
      
      private function escortBack(param1:Object) : void
      {
         this.updateData(param1);
         facade.sendNotification("CLOSE_VIEW");
         TTRManager.getIns().pushShipData(TTRManager.getIns().escortData);
         facade.sendNotification("UPDATE_LIST");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         myReward();
      }
      
      public function beginAttack(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.beginAttack",beginAttackBack,param1);
      }
      
      private function beginAttackBack(param1:Object) : void
      {
         this.updateData(param1);
         var _loc4_:Object = param1.escortData.userdata;
         var _loc3_:Array = [_loc4_];
         if(param1.hireData)
         {
            _loc3_.push(JSON.parse(param1.hireData));
            _loc3_[_loc3_.length - 1].isHire = true;
         }
         var _loc2_:int = 1100101;
         CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,{
            "message":{"playerInfos":_loc3_},
            "rid":param1.escortData.uid
         });
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      public function myReward() : void
      {
         sendMessage("scene.tongtianHandler.getRobEvent",myRewardBack,{"targetId":GameData.uid});
      }
      
      public function myRewardBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY_REWARD",param1);
      }
      
      public function myEvent(param1:Object = null) : void
      {
         if(TTRManager.getIns().escortData)
         {
            sendMessage("scene.tongtianHandler.getMyRobEvent",myEventBack,param1);
            myReward();
         }
      }
      
      private function myEventBack(param1:Object) : void
      {
         TTRManager.getIns().escortData.robEvents = param1.event;
         facade.sendNotification("UPDATE_MY_EVENT");
         this.createrTimeEvent();
         if(facade.hasProxy("TTRProxy"))
         {
            clearTime = setTimeout(myEvent,60000);
         }
      }
      
      public function refresh(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.freshEscortGood",refreshBack,param1);
      }
      
      private function refreshBack(param1:Object) : void
      {
         this.updateData(param1);
      }
      
      public function employeNum(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.getMyHiredCount",employeNumBack,param1);
      }
      
      private function employeNumBack(param1:Object) : void
      {
         EveryDaySetting.getIns().tongtianRiverHireNum = param1.count;
         facade.sendNotification("UPDATE_NUM");
      }
      
      public function employeApply(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.hireApply",employeApplyBack,param1);
      }
      
      private function employeApplyBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("HIRE_APPLY");
         alert(0,"报名成功");
      }
      
      public function employeList(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.getHiredList",employeListBack,param1);
      }
      
      private function employeListBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc5_:TTRHireVo = null;
         trace(param1);
         var _loc2_:Array = [];
         var _loc4_:Array = param1.list;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_];
            _loc5_ = new TTRHireVo(JSON.parse(_loc3_));
            _loc5_.initData = _loc3_;
            if(!Unify.uidIsMySelf(_loc5_.uid))
            {
               _loc2_.push(_loc5_);
            }
            _loc5_.count = param1.count[_loc5_.uid];
            _loc6_++;
         }
         Unify.arraySortByParam(_loc2_,"count");
         facade.sendNotification("HIRE_LIST",_loc2_);
      }
      
      public function buyTarget(param1:Object) : void
      {
         sendMessage("scene.tongtianHandler.freshEscortGoodWithTicket",buyTargetBack,param1);
      }
      
      private function buyTargetBack(param1:Object) : void
      {
         alert(0,"购买成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         this.updateData(param1);
      }
      
      private function updateData(param1:Object) : void
      {
         TTRManager.getIns().initData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_DATA");
      }
      
      private function createrTimeEvent() : void
      {
         clearTimeout(clearTime);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.createrTimeEvent();
      }
   }
}

