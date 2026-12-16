package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import modules.utils.TimeTextManager;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   
   public class OnlineRewardManager extends Singleton
   {
      
      protected var _tasks:Array = [];
      
      public function OnlineRewardManager()
      {
         super();
      }
      
      public static function getIns() : OnlineRewardManager
      {
         return Singleton.getIns(OnlineRewardManager);
      }
      
      public function get tasks() : Array
      {
         return _tasks;
      }
      
      public function set tasks(param1:Array) : void
      {
         _tasks = param1;
      }
      
      public function tasksPush(param1:Object) : void
      {
         _tasks.push(param1);
         Unify.arraySortByParam(_tasks,"id");
      }
      
      public function pushData(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(Unify.hasVo(_loc2_.id,"OnlineReward"))
            {
               push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TaskDataVo = null;
         if(param1)
         {
            _loc3_ = 0;
            while(_loc3_ < tasks.length)
            {
               _loc2_ = tasks[_loc3_];
               if(_loc2_.id == param1.id)
               {
                  _loc2_.status = param1.status;
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function push(param1:Object) : void
      {
         var _loc2_:TaskDataVo = new TaskDataVo();
         _loc2_.buildFromObject(param1);
         tasks.push(_loc2_);
      }
      
      public function removeData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < tasks.length)
         {
            TimeFactory.getIns().removeTime(tasks[_loc1_].id);
            _loc1_++;
         }
         TimeTextManager.getIns().removeTimeText("onlineReward");
         TimeFactory.getIns().removeTime("onlineReward");
         this.tasks.length = 0;
      }
      
      public function getTaskVo(param1:int) : TaskDataVo
      {
         var _loc3_:int = 0;
         var _loc2_:TaskDataVo = null;
         _loc3_ = 0;
         while(_loc3_ < tasks.length)
         {
            _loc2_ = tasks[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get currAndTotal() : String
      {
         var _loc5_:int = 0;
         var _loc4_:TaskDataVo = null;
         var _loc3_:int = 0;
         var _loc1_:int = 5;
         _loc5_ = 0;
         while(_loc5_ < tasks.length)
         {
            _loc4_ = tasks[_loc5_];
            if(_loc4_.status == 3)
            {
               _loc3_++;
            }
            _loc5_++;
         }
         var _loc2_:Number = _loc3_;
         _loc2_ = _loc3_ >= _loc1_ ? _loc1_ : _loc3_;
         return _loc2_ + "/" + _loc1_;
      }
      
      public function get currTask() : TaskDataVo
      {
         var _loc3_:int = 0;
         var _loc2_:TaskDataVo = null;
         var _loc1_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < tasks.length)
         {
            _loc2_ = tasks[_loc3_];
            _loc1_ = false;
            if(_loc2_.isCanGetReward)
            {
               _loc1_ = true;
            }
            else if(_loc2_.status == 1)
            {
               _loc1_ = true;
            }
            if(_loc1_)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get hasRed() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:TaskDataVo = null;
         _loc2_ = 0;
         while(_loc2_ < tasks.length)
         {
            _loc1_ = tasks[_loc2_];
            if(_loc1_.isCanGetReward)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

