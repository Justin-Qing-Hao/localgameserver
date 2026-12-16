package com.ywxgame.controller
{
   import com.ywxgame.models.manager.OnlineRewardManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.vo.module.OnlineRewardVo;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OnlineTaskCmd extends SimpleCommand
   {
      
      public static const UPDATE_TIME:String = "UPDATE_TIME";
      
      public function OnlineTaskCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var tasks:Array;
         var len:int;
         var i:int;
         var taskVo:TaskDataVo;
         var configVo:OnlineRewardVo;
         var time:Number;
         var key:String;
         var notification:INotification = param1;
         "CMD_ONLINE_TASK";
         tasks = OnlineRewardManager.getIns().tasks;
         len = int(tasks.length);
         i = 0;
         while(i < len)
         {
            taskVo = tasks[i];
            configVo = Unify.vo(taskVo.id,"OnlineReward") as OnlineRewardVo;
            time = configVo.targetNum - (taskVo.progress[configVo.targetId] || 0);
            key = String(taskVo.id);
            TimeFactory.getIns().removeTime(key);
            if(time > 0)
            {
               TimeFactory.getIns().createDownTime(key,time,function(param1:Object):void
               {
                  var _loc3_:int = 0;
                  var _loc4_:TaskDataVo = null;
                  var _loc2_:int = int(param1.key);
                  _loc3_ = 0;
                  while(_loc3_ < len)
                  {
                     _loc4_ = tasks[_loc3_];
                     if(_loc4_.id == _loc2_)
                     {
                        configVo = Unify.vo(taskVo.id,"OnlineReward") as OnlineRewardVo;
                        taskVo.progress[configVo.targetId] = configVo.targetNum - param1.value;
                        if(param1.value <= 0)
                        {
                           _loc4_.status = 2;
                           facade.sendNotification("UPDATE_LIGHT_EFFECT");
                        }
                     }
                     _loc3_++;
                  }
               },true);
               TimeFactory.getIns().getContentTime(key).showNum = 2;
            }
            i = i + 1;
         }
      }
   }
}

