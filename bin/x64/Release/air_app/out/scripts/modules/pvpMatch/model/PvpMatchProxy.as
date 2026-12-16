package modules.pvpMatch.model
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.PvpMatchManager;
   import models.proxys.RequestProxy;
   import modules.pvpMatch.utils.PvpMatchConst;
   import modules.utils.Unify;
   
   public class PvpMatchProxy extends RequestProxy
   {
      
      public static const NAME:String = "PvpMatchProxy";
      
      public static var blacklist:Number = 0;
      
      private var isMatch:Boolean;
      
      public function PvpMatchProxy(param1:String = null, param2:Object = null)
      {
         super("PvpMatchProxy",param2);
      }
      
      public function matchStart(param1:Object) : void
      {
         if(SkillModelManager.getIns().hasDisableSkill)
         {
            param1["blacklist"] = blacklist;
            sendMessage("scene.pvpHandler.matchStart",matchStartBack,param1);
         }
      }
      
      private function matchStartBack(param1:Object) : void
      {
         alert(0,"开始匹配");
         isMatch = true;
         facade.sendNotification("PVP_TIME_START");
         SimpleTextLog.getIns().log2("有没有机器人=" + param1.hasOwnProperty("robot"));
         if(param1.hasOwnProperty("robot"))
         {
            facade.sendNotification(PvpMatchConst.NF_PVP_ROBOT_DATA,param1);
         }
         trace(param1);
      }
      
      public function matchCancel(param1:Object) : void
      {
         if(isMatch)
         {
            isMatch = false;
            sendMessage("scene.pvpHandler.matchCancel",matchCancelBack,param1);
         }
      }
      
      private function matchCancelBack(param1:Object) : void
      {
         alert(0,"取消匹配");
         facade.sendNotification("PVP_TIME_CANCEL");
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.pvpHandler.getPVPRank",getRankBack,param1);
      }
      
      private function getRankBack(param1:Object) : void
      {
         Unify.log(param1);
         facade.sendNotification("RANK_UPDATE",param1);
      }
      
      public function getMyInfo(param1:Object) : void
      {
         sendMessage("scene.pvpHandler.getMyPVPRank",getMyInfoBack,param1);
      }
      
      private function getMyInfoBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY",param1);
      }
      
      public function getReward(param1:*) : void
      {
         sendMessage("scene.pvpHandler.getPvpReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         trace(param1);
         updateSaveData(param1);
         PvpMatchManager.getIns().initData(param1);
         facade.sendNotification(PvpMatchConst.UPDATE_REWARD);
      }
   }
}

