package com.ywxgame.controller
{
   import controllers.StartGameCmd;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LevelTaskChangeVo;
   import modules.tool.model.ToolProxy;
   import modules.utils.MaterialManager;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UserLevelAndTaskChangeCmd extends BasicUICommand
   {
      
      public function UserLevelAndTaskChangeCmd()
      {
         super();
      }
      
      private function needsInitialJobPrompt(player:UserVO, entry:Object) : Boolean
      {
         if(player == null || player.charId < 2001 || player.charId > 2008)
         {
            return false;
         }
         if(entry != null)
         {
            var savedId:int = entry.hasOwnProperty("jobId") ? int(entry.jobId) : int(entry.charId);
            if(savedId >= 2011 && savedId % 10 == player.charId % 10)
            {
               return false;
            }
         }
         var job:ChangeJobVo = ItemVoManager.getIns().getConfigVoById(player.charId,"ChangeJob") as ChangeJobVo;
         return job != null && job.roleGrade == 0 && player.level >= job.roleLev && ItemVoManager.getIns().isPassLevel(job.dungeonId);
      }
      
      override public function execute(param1:INotification) : void
      {
         var toolProxy:ToolProxy;
         var vo:LevelTaskChangeVo;
         var param:Object;
         var mc:MovieClip;
         var txt:TextField;
         var onClick:*;
         var notification:INotification = param1;
         "CMD_LEVEL_TASK_CHANGE";
         if(GameData.playerIsInTown)
         {
            onClick = function(param1:MouseEvent):void
            {
               getTopLayer().removeChild(mc);
               facade.sendNotification("CMD_CREATE_MODULE",param,vo.openModule);
            };
            toolProxy = facade.retrieveProxy("ToolProxy") as ToolProxy;
            param = {};
            if(toolProxy.checkChangeJob && (needsInitialJobPrompt(UserModelManager.getIns().playerUserVo1,StartGameCmd.P1) || needsInitialJobPrompt(UserModelManager.getIns().playerUserVo2,null)))
            {
               vo = ItemVoManager.getIns().getConfigVoById(1,"LevelTaskChange") as LevelTaskChangeVo;
               param["id"] = int(vo.openParam);
            }
            if(vo)
            {
               mc = MaterialManager.getIns().getMovieClip("openModule");
               txt = TextManager.createTextField(255,252,421,32,"center",24,16776960,true);
               txt.text = vo.describe;
               mc.addChild(txt);
               mc.btn.addEventListener("click",onClick);
               getTopLayer().addChild(mc);
            }
         }
      }
   }
}

