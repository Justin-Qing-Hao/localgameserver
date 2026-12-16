package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.LandingReward15HelperVo;
   import modules.utils.Unify;
   
   public class LR15Manager extends Singleton
   {
      
      private var data:Object = {};
      
      private var lrVos:Array;
      
      public var helpVo:LandingReward15HelperVo;
      
      public function LR15Manager()
      {
         super();
      }
      
      public static function getIns() : LR15Manager
      {
         return Singleton.getIns(LR15Manager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:ActivityVo = null;
         helpVo = Unify.vo(1,"LandingReward15Helper") as LandingReward15HelperVo;
         lrVos = Unify.vos("LandingReward15");
         if(param1.hasOwnProperty("summerLogin"))
         {
            data = param1.summerLogin[helpVo.activityId];
            if(data)
            {
               _loc2_ = Unify.vo(helpVo.activityId,"Activity");
               _loc2_.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(endTime);
               _loc2_.underTime = _loc2_.showUnderTime;
            }
            else
            {
               data = {};
            }
         }
      }
      
      public function get days() : int
      {
         return data.days || 0;
      }
      
      public function get openZz() : Boolean
      {
         return data.zhizun || 0;
      }
      
      public function get endTime() : Number
      {
         return data.endTime || 0;
      }
      
      public function get totalReward() : Object
      {
         return data.totalReward;
      }
      
      public function getReward(param1:int) : int
      {
         return data.totalReward[param1] || 0;
      }
      
      public function get heightVos() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < lrVos.length)
         {
            _loc2_ = lrVos[_loc3_];
            if(_loc2_.levelType == 2)
            {
               _loc1_.push(_loc2_);
            }
            _loc3_++;
         }
         Unify.arraySortByParam(_loc1_,"id");
         return _loc1_;
      }
      
      public function get canGetVos() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < lrVos.length)
         {
            _loc2_ = lrVos[_loc3_];
            if(days >= _loc2_.day)
            {
               if(_loc2_.levelType == 1)
               {
                  if(getReward(_loc2_.day) == 0)
                  {
                     _loc1_.push(_loc2_);
                  }
               }
               else if(_loc2_.levelType == 2)
               {
                  _loc1_.push(_loc2_);
               }
            }
            _loc3_++;
         }
         Unify.arraySortByParam(_loc1_,"id");
         return _loc1_;
      }
      
      public function getReward2(param1:int = 1, param2:int = 1) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = false;
         _loc4_ = param1;
         while(_loc4_ <= param2)
         {
            _loc3_ = Boolean(getReward(_loc4_));
            if(!_loc3_)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function get redPoint() : Boolean
      {
         var _loc1_:Boolean = false;
         if(totalReward && days <= helpVo.day)
         {
            _loc1_ = getReward2(1,days);
            if(_loc1_)
            {
               return true;
            }
            if(openZz)
            {
               if(getReward2(helpVo.day + 1,helpVo.day + days))
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

