package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.CampAgainstVo;
   import models.vo.module.CyclicTrialVo;
   import models.vo.module.ItemVoManager;
   import modules.activity.utils.ActivityConst;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class ActivityManager extends Singleton
   {
      
      private var data:Object = {};
      
      private var dataOther:Object = {};
      
      private var actReward:Object = {};
      
      private var actInfoSer:Object = {};
      
      private var campAgainstVo:CampAgainstVo;
      
      private var _campAgainstMy:Object;
      
      private var _campAgainstInfo:Object;
      
      private var _rebirthTower:Object;
      
      private var _loginAct:int = 0;
      
      public function ActivityManager()
      {
         super();
      }
      
      public static function getIns() : ActivityManager
      {
         return Singleton.getIns(ActivityManager);
      }
      
      public function initData(param1:Object) : void
      {
         data = param1.activity || {};
         actInfoSer = param1.actInfoSer || {};
         _loginAct = param1.loginAct || 0;
         this.updateCyclicTrial(param1);
         this.updateCampAgainstMy(param1);
         this.updateActReward(param1);
         if(!campAgainstVo)
         {
            campAgainstVo = Unify.vo(1,"CampAgainst");
         }
      }
      
      public function updateData(param1:Object) : void
      {
         if(param1.actFreeGifts)
         {
            RecordUserManager.getIns().actFreeGifts = param1.actFreeGifts;
         }
         if(param1.actInfoSer)
         {
            actInfoSer = param1.actInfoSer;
         }
      }
      
      public function updateRewardNum(param1:Object) : void
      {
         data[param1.activeId] = param1.cnt;
      }
      
      public function getRewardNum(param1:int) : int
      {
         if(data[param1])
         {
            return data[param1];
         }
         return -1;
      }
      
      public function checkSpecialId(param1:ActivityVo) : Boolean
      {
         if(param1.id == CommonConfig.shareActivityId)
         {
            if(param1.id == ActivityConst.saveId)
            {
               return true;
            }
            CreateComponent.createAutoWarnBar("",3,232);
            return false;
         }
         if(param1.id == 11)
         {
            if(DateModelManager.getIns().isTimeWithinByActivityId(12))
            {
               return true;
            }
            if(DateModelManager.getIns().isTimeWithinByActivityId(13))
            {
               return true;
            }
            if(DateModelManager.getIns().isTimeWithinByActivityId(14))
            {
               return true;
            }
            CreateComponent.createAutoWarnBar("",3,233);
            return false;
         }
         return true;
      }
      
      public function initDataOther(param1:Object) : void
      {
         dataOther = param1;
      }
      
      public function pushDataOther(param1:int, param2:Object) : void
      {
         dataOther[param1] = param2;
      }
      
      public function getDataOtherById(param1:int) : Object
      {
         return dataOther[param1];
      }
      
      public function updateDataOtherState(param1:int, param2:*) : void
      {
         RecordUserManager.getIns().currentRecordVo.actOpen[param1] = param2;
      }
      
      public function getDataOtherState(param1:int) : int
      {
         return int(RecordUserManager.getIns().currentRecordVo.actOpen[param1] || 0);
      }
      
      public function getDataOtherStateString(param1:int) : String
      {
         return RecordUserManager.getIns().currentRecordVo.actOpen[param1] || "";
      }
      
      public function updateCampAgainstMy(param1:Object) : void
      {
         if(param1.campAgainst)
         {
            _campAgainstMy = param1.campAgainst;
         }
      }
      
      public function updateCampAgainstInfo(param1:Object) : void
      {
         if(param1.npc)
         {
            _campAgainstInfo = param1;
         }
      }
      
      public function updateCampAgainstHeat(param1:Object) : void
      {
         var _loc2_:int = int(_campAgainstInfo.npc["npc_" + _campAgainstMy.camp] || 0);
         _loc2_ += param1.exp;
         _campAgainstInfo.npc["npc_" + _campAgainstMy.camp] = _loc2_;
      }
      
      public function get campAgainstHelp() : CampAgainstVo
      {
         return campAgainstVo;
      }
      
      public function get campAgainstMy() : Object
      {
         return _campAgainstMy;
      }
      
      public function get campAgainstInfo() : Object
      {
         return _campAgainstInfo;
      }
      
      public function get campHeats() : Array
      {
         var _loc2_:int = int(_campAgainstInfo.npc["npc_0"] || 0);
         var _loc1_:int = int(_campAgainstInfo.npc["npc_1"] || 0);
         _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
         _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
         return [_loc2_,_loc1_];
      }
      
      public function get campDuelPoint() : int
      {
         if(campAgainstMy)
         {
            return campAgainstMy.duelPoint;
         }
         return 0;
      }
      
      public function addCampDuelPoint(param1:int) : void
      {
         if(campAgainstMy)
         {
            campAgainstMy.duelPoint += param1;
         }
      }
      
      public function get campExpLev() : Object
      {
         var _loc3_:CampAgainstVo = campAgainstHelp;
         var _loc6_:Object = campAgainstMy;
         var _loc1_:int = int(_loc6_.exp);
         var _loc4_:Array = _loc3_.heatLevel.split(";");
         var _loc5_:Array = _loc3_.heatPoint.split(";");
         var _loc2_:int = Unify.getExpIndex(_loc5_,_loc1_) + 1;
         return {
            "exp":_loc1_,
            "level":_loc2_
         };
      }
      
      public function get campRed() : Boolean
      {
         var _loc1_:CampAgainstVo = null;
         if(campAgainstMy)
         {
            _loc1_ = campAgainstHelp;
            return campAgainstMy.camp >= 0 && campDuelPoint >= _loc1_.count;
         }
         return false;
      }
      
      public function get noReward() : Boolean
      {
         if(campAgainstMy)
         {
            return campAgainstMy.reward > 0 && campAgainstMy.rewardCamp > 0;
         }
         return false;
      }
      
      public function get speedDevelopRed() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         if(sdRechargeCount > 0)
         {
            _loc2_.push(3);
         }
         var _loc5_:Object = SDProxy.getSDVo();
         var _loc3_:Array = _loc5_.dungeonHelperType.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = ItemVoManager.getIns().getDungeonHelperNumRemain(_loc3_[_loc4_]);
            if(_loc1_ > 0)
            {
               _loc2_.push(_loc4_ + 1);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function get sdRechargeCount() : int
      {
         var _loc1_:int = Unify.speedDevelopRecNum;
         if(!isGetFreeGiftSD(SDProxy.getSDVo().welfareId))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function updateCyclicTrial(param1:Object) : void
      {
         if(param1.rebirthTower)
         {
            _rebirthTower = param1.rebirthTower;
            Unify.log("----轮回数据-------");
            Unify.log(_rebirthTower);
         }
      }
      
      public function get cyclicTrial() : Object
      {
         return _rebirthTower;
      }
      
      public function get cyclicTrialReward() : Object
      {
         return _rebirthTower.reward || {};
      }
      
      public function get cyclicTrialRedPoint() : Boolean
      {
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         if(!_rebirthTower)
         {
            return false;
         }
         var _loc2_:CyclicTrialVo = CyclicTrialProxy.help;
         var _loc5_:Array = _loc2_.dungeonId.split(";");
         var _loc3_:Object = cyclicTrialReward;
         var _loc4_:int = int(_loc5_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc1_ = _loc3_[_loc5_[_loc6_]];
            if(_loc1_ == 1)
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      public function get onlineRedPoint() : Boolean
      {
         if(Unify.week567)
         {
            return OnlineRewardManager.getIns().hasRed;
         }
         return false;
      }
      
      public function get yaoQingYouLiRedPoint() : Boolean
      {
         return OldRecordReturnManager.getIns().inviteeRedPoint;
      }
      
      public function get activityRedPoint() : Boolean
      {
         if(onlineRedPoint)
         {
            return true;
         }
         if(yaoQingYouLiRedPoint)
         {
            return true;
         }
         return false;
      }
      
      public function updateActReward(param1:*) : void
      {
         if(param1.actReward)
         {
            actReward = param1.actReward;
         }
      }
      
      public function getActReward(param1:int) : Boolean
      {
         return actReward[param1];
      }
      
      public function get isNewLandingReward() : Boolean
      {
         return _loginAct == GrowthChallengeProxy.helpVo.growthLandingReward;
      }
      
      public function isGetFreeGiftSD(param1:int) : Boolean
      {
         var _loc3_:Object = RecordUserManager.getIns().actFreeGifts;
         var _loc2_:Object = _loc3_.SpeedDevelop || {};
         if(_loc2_ && _loc2_[param1])
         {
            return true;
         }
         return false;
      }
      
      public function getDropNum(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Object = actInfoSer[param1] || {};
         if(_loc3_)
         {
            _loc4_ = int(_loc3_[param2] || 0);
         }
         return _loc4_;
      }
   }
}

