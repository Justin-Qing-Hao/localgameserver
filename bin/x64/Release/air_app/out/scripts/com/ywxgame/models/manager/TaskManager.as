package com.ywxgame.models.manager
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.utils.Dictionary;
   import localachievement.AchievementBridge;
   import localfix.LocalHolidayUI;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.UserVO;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TaskVo;
   import models.vo.module.VIPVo;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class TaskManager extends Singleton
   {
      
      private var data:Array;
      
      private var main:Array = [];
      
      private var day:Array = [];
      
      private var branch:Array = [];
      
      private var wanted:Array = [];
      
      private var version:Array = [];
      
      private var liveness:Array = [];
      
      private var holidays:Array = [];
      
      private var moduleNotices:Array = [];
      
      private var daily:Array = [];
      
      private var newPlayer:Array = [];
      
      private var loverTask:Array = [];
      
      private var game45Task:Array = [];
      
      private var oldRecordTask:Array = [];
      
      private var danFangTask:Array = [];
      
      private var chapterTask:Array = [];
      
      private var achieveTask:Array = [];
      
      private var treeWaterTask:Array = [];
      
      private var relicTask:Array = [];
      
      private var whiteDragonTask1:Array = [];
      
      private var whiteDragonTask2:Array = [];
      
      private var growthCollectTask:Array = [];
      
      private var maxYearYutuTask:Array = [];
      
      private var group:Array = [];
      
      private var _current:Array = [];
      
      private var completeDic:Dictionary;
      
      private var _type:int;
      
      public var newPlayerStartTime:Number;
      
      public function TaskManager()
      {
         super();
      }
      
      public static function getIns() : TaskManager
      {
         return Singleton.getIns(TaskManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:TaskDataVo = null;
         completeDic = new Dictionary();
         data = param1.quest as Array;
         main.length = day.length = branch.length = wanted.length = 0;
         liveness.length = 0;
         holidays.length = 0;
         moduleNotices.length = 0;
         daily.length = 0;
         group.length = 0;
         version.length = 0;
         newPlayer.length = 0;
         loverTask.length = 0;
         game45Task.length = 0;
         oldRecordTask.length = 0;
         danFangTask.length = 0;
         chapterTask.length = 0;
         achieveTask.length = 0;
         treeWaterTask.length = 0;
         relicTask.length = 0;
         whiteDragonTask1.length = 0;
         whiteDragonTask2.length = 0;
         growthCollectTask.length = 0;
         maxYearYutuTask.length = 0;
         group.length = 0;
         OnlineRewardManager.getIns().tasks.length = 0;
         for each(var _loc3_:Object in data)
         {
            _loc2_ = new TaskDataVo();
            _loc2_.buildFromObject(_loc3_);
            if(_loc2_.label == 0)
            {
               pushMain(_loc2_);
            }
            else if(_loc2_.label == 2)
            {
               day.push(_loc2_);
            }
            else if(_loc2_.label == 1)
            {
               branch.push(_loc2_);
            }
            else if(_loc2_.label == 3)
            {
               wanted.push(_loc2_);
            }
            else if(_loc2_.label == 99)
            {
               liveness.push(_loc2_);
            }
            else if(_loc2_.label == 95)
            {
               holidays.push(_loc2_);
            }
            else if(_loc2_.label == 94)
            {
               moduleNotices.push(_loc2_);
            }
            else if(_loc2_.label == 97)
            {
               daily.push(_loc2_);
            }
            else if(_loc2_.label == 4)
            {
               version.push(_loc2_);
            }
            else if(_loc2_.label == 98)
            {
               newPlayer.push(_loc2_);
            }
            else if(_loc2_.label == 93)
            {
               loverTask.push(_loc2_);
            }
            else if(_loc2_.label == 91)
            {
               game45Task.push(_loc2_);
            }
            else if(_loc2_.label == 92)
            {
               oldRecordTask.push(_loc2_);
            }
            else if(_loc2_.label == 90)
            {
               danFangTask.push(_loc2_);
            }
            else if(_loc2_.label == 89)
            {
               chapterTask.push(_loc2_);
            }
            else if(_loc2_.label == 88)
            {
               achieveTask.push(_loc2_);
            }
            else if(_loc2_.label == 87)
            {
               treeWaterTask.push(_loc2_);
            }
            else if(_loc2_.label == 86)
            {
               relicTask.push(_loc2_);
            }
            else if(_loc2_.label == 84)
            {
               whiteDragonTask1.push(_loc2_);
            }
            else if(_loc2_.label == 85)
            {
               whiteDragonTask2.push(_loc2_);
            }
            else if(_loc2_.label == 83)
            {
               growthCollectTask.push(_loc2_);
            }
            else if(_loc2_.label == 82)
            {
               maxYearYutuTask.push(_loc2_);
            }
            else if(_loc2_.label == 96)
            {
               OnlineRewardManager.getIns().tasksPush(_loc2_);
            }
            else if(_loc2_.label == 5)
            {
               group.push(_loc2_);
            }
            if(_loc2_.status == 3)
            {
               completeDic[_loc2_.id] = true;
            }
         }
         this.extractTask(day,2);
         AchievementBridge.entry(param1);
      }
      
      private function pushMain(param1:TaskDataVo) : void
      {
         if(ItemVoManager.getIns().hasConfigVoById(param1.id,"TaskType"))
         {
            main.push(param1);
         }
      }
      
      public function set type(param1:int) : void
      {
         _type = param1;
         if(param1 == 0)
         {
            _current = main;
         }
         else if(param1 == 2)
         {
            _current = day;
         }
         else if(param1 == 1)
         {
            _current = branch;
         }
         else if(param1 == 3)
         {
            _current = wanted;
         }
         else if(param1 == 99)
         {
            _current = liveness;
         }
         else if(param1 == 4)
         {
            _current = version;
         }
         else if(param1 == 98)
         {
            _current = newPlayer;
         }
         else if(param1 == 93)
         {
            _current = loverTask;
         }
         else if(param1 == 91)
         {
            _current = game45Task;
         }
         else if(param1 == 90)
         {
            _current = danFangTask;
         }
         else if(param1 == 89)
         {
            _current = chapterTask;
         }
         else if(param1 == 88)
         {
            _current = achieveTask;
         }
         else if(param1 == 87)
         {
            _current = treeWaterTask;
         }
         else if(param1 == 86)
         {
            _current = relicTask;
         }
         else if(param1 == 84)
         {
            _current = whiteDragonTask1;
         }
         else if(param1 == 85)
         {
            _current = whiteDragonTask2;
         }
         else if(param1 == 83)
         {
            _current = growthCollectTask;
         }
         else if(param1 == 82)
         {
            _current = maxYearYutuTask;
         }
         else if(param1 == 5)
         {
            _current = group;
         }
         if(notRemoveTask(param1))
         {
            removeCompleteTask(_current);
         }
         if(param1 == 2 || param1 == 4)
         {
            extractTask(_current,param1);
         }
      }
      
      private function notRemoveTask(param1:*) : Boolean
      {
         return param1 != 91 && param1 != 90 && param1 != 89 && param1 != 88 && param1 != 87 && param1 != 86 && param1 != 84 && param1 != 85 && param1 != 5 && param1 != 83 && param1 != 82;
      }
      
      private function extractTask(param1:Array, param2:int) : void
      {
         var _loc3_:TaskVo = null;
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         var _loc9_:Boolean = false;
         var _loc8_:TaskDataVo = null;
         Unify.showTime(0);
         var _loc5_:Object = ItemVoManager.getIns().getConfigData("TaskType");
         var _loc7_:UserVO = UserModelManager.getIns().playerUserVo1;
         for(var _loc10_:String in _loc5_)
         {
            _loc3_ = new TaskVo();
            _loc3_.buildFromObject(_loc5_[_loc10_]);
            if(_loc3_.label == param2)
            {
               if(_loc7_.level >= _loc3_.level)
               {
                  if(_loc3_.preTaskId == -1 || taskIsCompleteById(_loc3_.preTaskId))
                  {
                     if(_loc3_.perDungeonId == -1 || perDungeonDo(_loc3_.perDungeonId))
                     {
                        _loc4_ = false;
                        _loc6_ = 0;
                        while(_loc6_ < _current.length)
                        {
                           if(_current[_loc6_].id == _loc3_.id)
                           {
                              _loc4_ = true;
                              break;
                           }
                           _loc6_++;
                        }
                        if(_loc4_ == false)
                        {
                           _loc9_ = true;
                           if(_loc3_.activityId > 0)
                           {
                              _loc9_ = DateModelManager.getIns().isTimeWithinByActivityId(_loc3_.activityId);
                           }
                           if(!taskIsCompleteById(_loc3_.id) && _loc9_)
                           {
                              if(!findTask(param1,_loc3_.id))
                              {
                                 _loc8_ = new TaskDataVo();
                                 _loc8_.id = _loc3_.id;
                                 _loc8_.taskClass = _loc3_.taskClass;
                                 param1.push(_loc8_);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function perDungeonDo(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:LevelRecordVO = LevelModelManager.getIns().getRecordById(param1);
         if(_loc2_ && _loc2_.passNum > 0)
         {
            return true;
         }
         return _loc3_;
      }
      
      public function updateList(param1:int) : void
      {
         extractTask(_current,param1);
      }
      
      public function get current() : Array
      {
         return _current;
      }
      
      public function stateAccept(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < current.length)
         {
            _loc2_ = current[_loc3_];
            if(_loc2_.id == param1.id)
            {
               _loc2_.status = param1.status;
               _loc2_.progress = param1.progress;
               break;
            }
            _loc3_++;
         }
      }
      
      public function stateGiveup(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < current.length)
         {
            _loc2_ = current[_loc3_];
            if(_loc2_.id == param1)
            {
               _loc2_.status = 0;
               break;
            }
            _loc3_++;
         }
      }
      
      public function updateProgress(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < current.length)
         {
            _loc2_ = current[_loc3_];
            if(_loc2_.id == param1.id)
            {
               _loc2_.progress = param1.progress;
               _loc2_.status = param1.status;
               break;
            }
            _loc3_++;
         }
      }
      
      public function pushTask(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:TaskDataVo = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            _loc2_ = new TaskDataVo();
            _loc2_.buildFromObject(_loc3_);
            if(_loc2_.label == 0)
            {
               pushMain(_loc2_);
            }
            else if(_loc2_.label == 2)
            {
               day.push(_loc2_);
            }
            else if(_loc2_.label == 1)
            {
               branch.push(_loc2_);
            }
            else if(_loc2_.label == 3)
            {
               wanted.push(_loc2_);
            }
            else if(_loc2_.label == 99)
            {
               liveness.push(_loc2_);
            }
            else if(_loc2_.label == 95)
            {
               holidays.push(_loc2_);
            }
            else if(_loc2_.label == 94)
            {
               moduleNotices.push(_loc2_);
            }
            else if(_loc2_.label == 97)
            {
               daily.push(_loc2_);
            }
            else if(_loc2_.label == 4)
            {
               version.push(_loc2_);
            }
            else if(_loc2_.label == 98)
            {
               newPlayer.push(_loc2_);
            }
            else if(_loc2_.label == 93)
            {
               loverTask.push(_loc2_);
            }
            else if(_loc2_.label == 91)
            {
               game45Task.push(_loc2_);
            }
            else if(_loc2_.label == 92)
            {
               oldRecordTask.push(_loc2_);
            }
            else if(_loc2_.label == 88)
            {
               achieveTask.push(_loc2_);
            }
            else if(_loc2_.label == 84)
            {
               whiteDragonTask1.push(_loc2_);
            }
            _loc4_++;
         }
      }
      
      public function updateTask(param1:Object) : void
      {
         var task:Object = param1;
         var checkTask:* = function(param1:Array):void
         {
            var _loc3_:int = 0;
            var _loc2_:TaskDataVo = null;
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ = param1[_loc3_];
               if(_loc2_.id == task.id)
               {
                  _loc2_.progress = task.progress;
                  _loc2_.status = task.status;
                  break;
               }
               _loc3_++;
            }
         };
         checkTask(main);
         checkTask(day);
         checkTask(branch);
         checkTask(wanted);
         if(TaskProxy.getTaskLabel(task.id) == 99)
         {
            checkTask(liveness);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 95)
         {
            checkTask(holidays);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 94)
         {
            checkTask(moduleNotices);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 97)
         {
            checkTask(daily);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 4)
         {
            checkTask(version);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 98)
         {
            checkTask(newPlayer);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 93)
         {
            checkTask(loverTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 91)
         {
            checkTask(game45Task);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 90)
         {
            checkTask(danFangTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 92)
         {
            checkTask(oldRecordTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 89)
         {
            checkTask(chapterTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 88)
         {
            checkTask(achieveTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 87)
         {
            checkTask(treeWaterTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 86)
         {
            checkTask(relicTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 84)
         {
            checkTask(whiteDragonTask1);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 85)
         {
            checkTask(whiteDragonTask2);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 83)
         {
            checkTask(growthCollectTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 82)
         {
            checkTask(maxYearYutuTask);
         }
         else if(TaskProxy.getTaskLabel(task.id) == 5)
         {
            checkTask(group);
         }
      }
      
      public function stateGetReward(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < current.length)
         {
            _loc2_ = current[_loc3_];
            if(_loc2_.id == param1)
            {
               _loc2_.status = 3;
               completeDic[_loc2_.id] = true;
               if(notRemoveTask(_loc2_.label))
               {
                  current.splice(_loc3_,1);
               }
               break;
            }
            _loc3_++;
         }
      }
      
      public function showMain() : Array
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < main.length)
         {
            _loc1_ = main[_loc2_];
            if(_loc1_.status == 2)
            {
               return [_loc1_];
            }
            if(_loc1_.status == 1)
            {
               return [_loc1_];
            }
            _loc2_++;
         }
         return [];
      }
      
      private function removeCompleteTask(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(param1[_loc2_].status == 3)
            {
               param1.splice(_loc2_--,1);
            }
            _loc2_++;
         }
      }
      
      private function removeUnacceptedTask(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(param1[_loc2_].status == 0)
            {
               param1.splice(_loc2_--,1);
            }
            _loc2_++;
         }
      }
      
      public function showNavigate() : Array
      {
         var _loc2_:Array = checkNextTask(branch);
         var _loc1_:Array = showMain().concat(day).concat(_loc2_).concat(wanted).concat(version);
         removeCompleteTask(_loc1_);
         removeUnacceptedTask(_loc1_);
         return _loc1_;
      }
      
      public function checkTaskIsComplete() : Boolean
      {
         if(checkTaskCom(main))
         {
            return true;
         }
         if(checkTaskCom(day))
         {
            return true;
         }
         if(checkTaskCom(branch))
         {
            return true;
         }
         if(checkTaskCom(wanted))
         {
            return true;
         }
         if(checkTaskCom(version))
         {
            return true;
         }
         return false;
      }
      
      private function checkTaskCom(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:TaskDataVo = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_.status == 2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function taskIsCompleteById(param1:int) : Boolean
      {
         if(completeDic.hasOwnProperty(param1))
         {
            return true;
         }
         return false;
      }
      
      public function getLivenessData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < liveness.length)
         {
            _loc3_ = liveness[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getHolidaysData(param1:int) : TaskDataVo
      {
         if(LocalHolidayUI.isLocal())
         {
            return TaskDataVo(LocalHolidayUI.task(param1));
         }
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < holidays.length)
         {
            _loc3_ = holidays[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function get holidayDatas() : Array
      {
         if(LocalHolidayUI.isLocal())
         {
            return LocalHolidayUI.tasks();
         }
         return holidays;
      }
      
      public function getChapterData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < chapterTask.length)
         {
            _loc3_ = chapterTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getAchieveTask(param1:int) : TaskDataVo
      {
         return TaskDataVo(AchievementBridge.task(param1));
      }
      
      public function pushAchieveTask(param1:Object) : void
      {
         var _loc2_:TaskDataVo = new TaskDataVo();
         _loc2_.buildFromObject(param1);
         achieveTask.push(_loc2_);
      }
      
      public function getTreeWaterTask(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < treeWaterTask.length)
         {
            _loc3_ = treeWaterTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getRelicTask(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < relicTask.length)
         {
            _loc3_ = relicTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getWhiteDragonTask1(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < whiteDragonTask1.length)
         {
            _loc3_ = whiteDragonTask1[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getWhiteDragonTaskByTabLabel(param1:int, param2:Array = null) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:TaskDataVo = null;
         var _loc3_:Array = [];
         if(param2 == null)
         {
            param2 = whiteDragonTask1;
         }
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            if(_loc4_.config.tabLabel == param1)
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc3_,"order");
         return _loc3_;
      }
      
      public function getWhiteDragonTask2(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < whiteDragonTask2.length)
         {
            _loc3_ = whiteDragonTask2[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getGrowthCollectTask(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < growthCollectTask.length)
         {
            _loc3_ = growthCollectTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getMaxYearYutuTask(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < maxYearYutuTask.length)
         {
            _loc3_ = maxYearYutuTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         Error("服务器未接到任务" + param1);
         return null;
      }
      
      public function initWhiteDragonTask(param1:Object) : void
      {
         var _loc2_:TaskDataVo = null;
         var _loc3_:Object = param1.newQuest || {};
         for each(var _loc4_:Object in _loc3_)
         {
            _loc2_ = new TaskDataVo();
            _loc2_.buildFromObject(_loc4_);
            if(_loc2_.label == 85)
            {
               whiteDragonTask2.push(_loc2_);
            }
         }
      }
      
      public function getModuleNoticeData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < moduleNotices.length)
         {
            _loc3_ = moduleNotices[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function checkModuleNoticeIsComplete() : Boolean
      {
         if(checkTaskCom(moduleNotices))
         {
            return true;
         }
         return false;
      }
      
      public function get moduleNoticeDatas() : Array
      {
         return moduleNotices;
      }
      
      public function checkTreeWaterIsComplete() : Boolean
      {
         if(checkTaskCom(treeWaterTask))
         {
            return true;
         }
         return false;
      }
      
      public function checkRelicIsComplete() : Boolean
      {
         if(checkTaskCom(relicTask))
         {
            return true;
         }
         return false;
      }
      
      public function checkWhite1IsComplete() : Boolean
      {
         var _loc1_:Array = TaskManager.getIns().getWhiteDragonTaskByTabLabel(0);
         if(checkTaskCom(_loc1_))
         {
            return true;
         }
         return false;
      }
      
      public function checkWhite2IsComplete() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc1_ = TaskManager.getIns().getWhiteDragonTaskByTabLabel(_loc3_);
            _loc2_ = _loc2_.concat(_loc1_);
            _loc3_++;
         }
         _loc2_ = _loc2_.concat(whiteDragonTask2);
         if(checkTaskCom(_loc2_))
         {
            return true;
         }
         return false;
      }
      
      public function checkWhiteIsComByLabel(param1:*) : Boolean
      {
         var _loc3_:Array = [];
         var _loc2_:Array = getWhiteDragonTaskByTabLabel(param1,whiteDragonTask1);
         _loc3_ = _loc3_.concat(_loc2_);
         _loc2_ = getWhiteDragonTaskByTabLabel(param1,whiteDragonTask2);
         _loc3_ = _loc3_.concat(_loc2_);
         if(checkTaskCom(_loc3_))
         {
            return true;
         }
         return false;
      }
      
      public function checkLivenessIsComplete() : Boolean
      {
         if(checkTaskCom(liveness))
         {
            return true;
         }
         return false;
      }
      
      public function checkGrowthCollectTaskIsComplete() : Boolean
      {
         if(checkTaskCom(growthCollectTask))
         {
            return true;
         }
         return false;
      }
      
      public function getDailyData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < daily.length)
         {
            _loc3_ = daily[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function checkDailyComplete() : Boolean
      {
         var _loc6_:int = 0;
         var _loc5_:TaskDataVo = null;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc1_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < daily.length)
         {
            _loc5_ = daily[_loc6_];
            if(_loc5_.id == 970002)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc5_.id,"DailyTask");
               _loc4_ = DateModelManager.getIns().onlineTime;
               _loc2_ = Number(_loc3_.targetNum);
               _loc4_ /= 60000;
               _loc1_ = int(_loc5_.progress[_loc3_.targetId.split(";")[0]] || 0);
               _loc4_ += _loc1_;
               if(_loc4_ > _loc2_ + 1)
               {
                  if(_loc5_.status != 3)
                  {
                     return true;
                  }
               }
            }
            else if(_loc5_.status == 2)
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      public function stateGetRewardDaily(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < daily.length)
         {
            _loc2_ = daily[_loc3_];
            if(_loc2_.id == param1.id)
            {
               _loc2_.status = param1.status;
               _loc2_.progress = param1.progress;
               completeDic[_loc2_.id] = true;
               break;
            }
            _loc3_++;
         }
      }
      
      public function getNewPlayerData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < newPlayer.length)
         {
            _loc3_ = newPlayer[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function checkNewPlayerIsComplete() : Boolean
      {
         if(checkTaskCom(newPlayer))
         {
            return true;
         }
         return false;
      }
      
      public function getNewPlayerCurrDay() : int
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         if(newPlayerStartTime == 0)
         {
            _loc2_ = 1;
         }
         else
         {
            _loc1_ = GameData.serverTime - newPlayerStartTime;
            _loc2_ = Math.ceil(_loc1_ / DateModelManager.getIns().oneDayMillisecond);
         }
         return _loc2_;
      }
      
      public function getLoverTaskData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < loverTask.length)
         {
            _loc3_ = loverTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getGame45TaskData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < game45Task.length)
         {
            _loc3_ = game45Task[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getGame45TaskDatas() : Array
      {
         Unify.arraySortByParam(game45Task,"order");
         return game45Task;
      }
      
      public function checkGame45TaskComplete() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:TaskDataVo = null;
         _loc2_ = 0;
         while(_loc2_ < game45Task.length)
         {
            _loc1_ = game45Task[_loc2_];
            if(_loc1_.status == 2)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function getDanFangTaskData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < danFangTask.length)
         {
            _loc3_ = danFangTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getOldRecordTaskData(param1:int) : TaskDataVo
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < oldRecordTask.length)
         {
            _loc3_ = oldRecordTask[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function checkOldRecordTaskIsComplete() : Boolean
      {
         if(checkTaskCom(oldRecordTask))
         {
            return true;
         }
         return false;
      }
      
      public function checkBranch() : Boolean
      {
         var _loc2_:TaskDataVo = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < branch.length)
         {
            _loc2_ = branch[_loc1_];
            if(_loc2_.status === 0 || _loc2_.status === 2)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkVersion() : Boolean
      {
         var _loc2_:TaskDataVo = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < version.length)
         {
            _loc2_ = version[_loc1_];
            if(_loc2_.status === 0 || _loc2_.status === 2)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkDay() : Boolean
      {
         var _loc2_:TaskDataVo = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < day.length)
         {
            _loc2_ = day[_loc1_];
            if(!ActivityManager.getIns().getDataOtherState(ActivityCommon.dayTaskRedPoint))
            {
               if(_loc2_.status === 0 && dayTaskNum > 0)
               {
                  return true;
               }
            }
            if(_loc2_.status === 2)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function get dayTaskNum() : int
      {
         var _loc1_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc1_)
         {
            return _loc1_.dailyTaskAccNum - EveryDaySetting.getIns().dailyQuestCnt;
         }
         return 0;
      }
      
      public function findTask(param1:Array, param2:int) : Object
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_].id == param2)
            {
               return param1[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function sortTask(param1:Array) : void
      {
         Unify.arraySortByParams(param1,["status","id"],true);
      }
      
      public function checkNextTask(param1:Array, param2:String = "TaskType") : Array
      {
         var _loc9_:int = 0;
         var _loc4_:TaskDataVo = null;
         var _loc14_:Object = null;
         var _loc12_:* = null;
         var _loc6_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc5_:Object = null;
         var _loc15_:Array = [];
         var _loc3_:Object = {};
         var _loc16_:Object = {};
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc4_ = param1[_loc9_];
            _loc14_ = Unify.vo(_loc4_.id,param2);
            _loc3_[_loc4_.id] = _loc4_;
            _loc16_[_loc4_.id] = {
               "id":_loc4_.id,
               "status":_loc4_.status,
               "nextId":_loc14_.nextTaskId,
               "isStartNode":false
            };
            _loc9_++;
         }
         var _loc11_:Object = {};
         for each(var _loc10_:Object in _loc16_)
         {
            if(_loc10_.nextId > 0)
            {
               _loc11_[_loc10_.nextId] = true;
            }
         }
         for each(_loc10_ in _loc16_)
         {
            if(!_loc11_[_loc10_.id])
            {
               _loc10_.isStartNode = true;
            }
         }
         var _loc17_:Object = {};
         var _loc8_:Array = [];
         for each(_loc10_ in _loc16_)
         {
            if(_loc10_.isStartNode)
            {
               _loc12_ = _loc10_;
               _loc6_ = true;
               while(_loc12_)
               {
                  if(_loc6_ || _loc12_.prevStatusWas3 && _loc12_.status != 3)
                  {
                     if(!_loc17_[_loc12_.id])
                     {
                        _loc8_.push(_loc12_);
                        _loc17_[_loc12_.id] = true;
                     }
                  }
                  _loc13_ = _loc12_.status == 3;
                  if(_loc12_.nextId > 0 && _loc12_.status == 3)
                  {
                     _loc5_ = _loc16_[_loc12_.nextId];
                     if(_loc5_)
                     {
                        _loc5_.prevStatusWas3 = _loc13_;
                        _loc12_ = _loc5_;
                        _loc6_ = false;
                        continue;
                     }
                  }
                  break;
               }
            }
         }
         for each(var _loc7_:Object in _loc8_)
         {
            _loc15_.push(_loc3_[_loc7_.id]);
         }
         return _loc15_;
      }
   }
}

