package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.MaxYearHelperVo;
   import models.vo.module.MaxYearTaskVo;
   import models.vo.module.ShopVo;
   import modules.utils.Unify;
   
   public class MaxYearManager extends Singleton
   {
      
      private var _helpVo:MaxYearHelperVo;
      
      private var _actVo:ActivityVo;
      
      private var _taskConfigs:Array = [];
      
      private var _taskLast:MaxYearTaskVo;
      
      public function MaxYearManager()
      {
         super();
      }
      
      public static function getIns() : MaxYearManager
      {
         return Singleton.getIns(MaxYearManager);
      }
      
      public function initData(param1:Object) : void
      {
         _helpVo = Unify.vo(1,"MaxYearHelper") as MaxYearHelperVo;
         _actVo = Unify.vo(_helpVo.activityId,"Activity");
      }
      
      public function getChildId(param1:int) : int
      {
         return _actVo.childIds[param1];
      }
      
      public function get helpVo() : MaxYearHelperVo
      {
         return _helpVo;
      }
      
      public function get activityVo() : ActivityVo
      {
         return _actVo;
      }
      
      public function get taskConfigs() : Array
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:MaxYearTaskVo = null;
         var _loc1_:TaskDataVo = null;
         if(_taskConfigs.length == 0)
         {
            _loc2_ = Unify.vos("MaxYearTask");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               if(_loc3_.tabLabel == 1)
               {
                  _loc3_.order2 = _loc3_.order;
                  _loc1_ = TaskManager.getIns().getMaxYearYutuTask(_loc3_.id);
                  if(_loc1_)
                  {
                     if(_loc1_.isCanGetReward)
                     {
                        _loc3_.order2 = 1;
                     }
                     else if(_loc1_.isCanGetComplete)
                     {
                        _loc3_.order2 *= 10000;
                     }
                  }
                  _taskConfigs.push(_loc3_);
               }
               else
               {
                  _taskLast = _loc3_;
               }
               _loc4_++;
            }
            Unify.arraySortByParam(_taskConfigs,"order2");
         }
         return _taskConfigs;
      }
      
      public function get taskLast() : MaxYearTaskVo
      {
         return _taskLast;
      }
      
      public function get redPoint() : Boolean
      {
         if(redPointWang)
         {
            return true;
         }
         if(redPointBailong)
         {
            return true;
         }
         if(redPointYutu)
         {
            return true;
         }
         if(redPointPixiu)
         {
            return true;
         }
         if(redPointJizi)
         {
            return true;
         }
         return false;
      }
      
      public function get redPointWang() : Boolean
      {
         var _loc2_:ActivityVo = Unify.vo(getChildId(0),"Activity");
         var _loc1_:Boolean = Boolean(EveryDaySetting.getIns().resetActivityReward[_loc2_.id]);
         return !_loc1_;
      }
      
      public function get redPointBailong() : Boolean
      {
         var _loc1_:int = 5;
         var _loc3_:int = LoginRewardOtherUserManager.getIns().day;
         var _loc2_:Boolean = LoginRewardOtherUserManager.getIns().todayIsGetReward;
         if(!_loc2_)
         {
            if(_loc3_ < _loc1_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get redPointYutu() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = taskConfigs;
         var _loc3_:TaskDataVo = TaskManager.getIns().getMaxYearYutuTask(taskLast.id);
         if(_loc3_.isNoComplete)
         {
            if(Unify.player.quxiefu > 0)
            {
               return true;
            }
         }
         else if(_loc3_.isCanGetReward)
         {
            return true;
         }
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = TaskManager.getIns().getMaxYearYutuTask(_loc1_[_loc2_].id);
            if(_loc3_ && _loc3_.isCanGetReward)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function get redPointPixiu() : Boolean
      {
         var _loc1_:int = ShareCountManager.boxById(helpVo.dungeonTreasureShareId);
         return _loc1_ > 0;
      }
      
      public function get redPointJizi() : Boolean
      {
         var _loc8_:int = 0;
         var _loc11_:ShopVo = null;
         var _loc7_:Array = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc1_:int = 0;
         var _loc9_:int = 0;
         if(Unify.getServerData("maxYearFont").noRed)
         {
            return false;
         }
         var _loc5_:ActivityVo = Unify.vo(getChildId(4),"Activity");
         var _loc4_:Array = Unify.vosByArray(_loc5_.childIds,"Shop");
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc11_ = _loc4_[_loc8_];
            _loc7_ = _loc11_.consume_subType.split(",");
            _loc6_ = _loc11_.consume_count.split(",");
            _loc2_ = int(_loc7_.length);
            _loc3_ = 0;
            _loc10_ = 0;
            while(_loc10_ < _loc2_)
            {
               _loc1_ = int(_loc7_[_loc10_]);
               _loc9_ = BagModelManager.getIns().getUseItemNumById(_loc1_);
               if(_loc9_ > 0)
               {
                  _loc3_++;
               }
               _loc10_++;
            }
            if(_loc3_ == _loc2_)
            {
               return true;
            }
            _loc8_++;
         }
         return false;
      }
      
      public function clear() : void
      {
         _taskConfigs = [];
      }
      
      public function setPetFight(param1:String) : void
      {
         var rId:String = param1;
         var proxy:RequestProxy = new RequestProxy();
         proxy.sendMessage("scene.activityHandler.setActivityClose",function(param1:*):void
         {
            ActivityManager.getIns().updateDataOtherState(param1.id,param1.state);
         },{
            "id":helpVo.activityId,
            "state":rId
         });
      }
   }
}

