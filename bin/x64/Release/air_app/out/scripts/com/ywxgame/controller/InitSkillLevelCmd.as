package com.ywxgame.controller
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.SeverStoreManager;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class InitSkillLevelCmd extends SimpleCommand
   {
      
      public function InitSkillLevelCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_INIT_SKILL_LEVEL";
         checkUserSetSkill(UserModelManager.getIns().playerUserVo1,0);
         checkUserSetSkill(UserModelManager.getIns().playerUserVo2,1);
      }
      
      protected function checkUserSetSkill(param1:UserVO, param2:int) : void
      {
         if(!param1 || param1.level != 1)
         {
            return;
         }
         var saved:Object = {};
         var bound:Object = {};
         var actions:Array = ["skill1","skill2","skill3","skill4","skill5","SkillPassive","skillXp","Item1","Item2"];
         for each(var action:String in actions)
         {
            var entry:Object = param1.realTakeSkill[action];
            if(entry)
            {
               if(entry.skid > 0)
               {
                  var config:SkillConfigVO = param1.getSkillConfigByID(entry.skid);
                  if(config && (config.skillType != 1 || config.level > 0))
                  {
                     saved[action] = entry.skid;
                     bound[String(entry.skid)] = true;
                  }
                  else
                  {
                     param1.setTakeSkill(-1,-1,action);
                  }
               }
               else if(entry.itemId > 0)
               {
                  saved[action] = entry.itemId;
               }
            }
         }
         for each(var skill:SkillConfigVO in param1.getAllSkillConfig())
         {
            if(!(!skill || skill.skillType == 1 && skill.level <= 0 || bound[String(skill.id)]))
            {
               action = null;
               if(skill.skillType == 1)
               {
                  var slot:int = int(skill.order.substr(1)) + 1;
                  if(slot >= 1 && slot <= 5 && !saved.hasOwnProperty("skill" + slot))
                  {
                     action = "skill" + slot;
                  }
                  else
                  {
                     var i:int = 1;
                     while(i <= 5)
                     {
                        if(!saved.hasOwnProperty("skill" + i))
                        {
                           action = "skill" + i;
                           break;
                        }
                        i++;
                     }
                  }
               }
               else if(skill.skillType == 2 && !saved.hasOwnProperty("SkillPassive"))
               {
                  action = "SkillPassive";
               }
               else if(skill.skillType == 3 && !saved.hasOwnProperty("skillXp"))
               {
                  action = "skillXp";
               }
               if(action)
               {
                  saved[action] = skill.id;
                  bound[String(skill.id)] = true;
                  param1.setTakeSkill(skill.id,-1,action);
               }
            }
         }
         var request:RequestVO = new RequestVO("scene.userHandler.saveClientStore",{
            "key":SeverStoreManager.getIns().getKeyComplete("setKeyboard",param2),
            "value":saved
         });
         facade.sendNotification("cmdRequestServer",request);
         facade.sendNotification(Const.NF_CHANGE_SKILL,param1);
      }
   }
}

