package controllers
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import models.GameData;
   import models.managers.PetModelManamger;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import modules.jobRank.model.JobRankProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartGameCmd extends SimpleCommand
   {
      
      public static var P1:Object;
      
      public function StartGameCmd()
      {
         super();
         "cmdStartGame";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:* = null;
         var _loc8_:* = null;
         var _loc5_:* = null;
         var _loc9_:* = null;
         var _loc6_:UserVO = null;
         var _loc2_:Object = null;
         UserVOBase.Reset_EID();
         var _loc4_:Object = param1.getBody();
         SimpleTextLog.getIns().log2("StartGameCmd");
         var _loc7_:PlayerInfoVO = new PlayerInfoVO();
         _loc7_.updateFromObject(_loc4_.info);
         UserModelManager.getIns().setCurretPlayerInfo(_loc7_);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = RecordUserManager.getIns().ticket;
         UserModelManager.getIns().getCurretPlayerInfo().rechargeMoney = RecordUserManager.getIns().rechargeMoney;
         UserModelManager.getIns().getCurretPlayerInfo().totalRechargeMoney = RecordUserManager.getIns().totalRechargeMoney;
         UserModelManager.getIns().getCurretPlayerInfo().yuanbao = RecordUserManager.getIns().yuanbao;
         UserModelManager.getIns().getCurretPlayerInfo().jingshu = RecordUserManager.getIns().jingshu;
         UserModelManager.getIns().clearPetForestPos();
         UserModelManager.getIns().clearTownMapPos();
         JobRankProxy.setNewRankRewardState(_loc4_.info.newRank);
         ClickRoleHead.index = 0;
         if(!_loc4_.info.p1)
         {
            _loc7_.pMode = 1;
            _loc6_ = UserVO.getTest();
            _loc6_.isMe = true;
            _loc6_.configVo = ManModelManager.getIns().getManById(_loc6_.charId,true);
            _loc7_.setP1(_loc6_);
         }
         else
         {
            _loc2_ = _loc4_.info.p1;
            if(_loc2_)
            {
               _loc7_.pMode = 1;
               _loc7_.setP1(UserModelManager.getIns().BuildUserVoByObject(_loc2_,1,_loc4_.info.uid,"role",1,_loc4_.info.name));
               if(_loc4_.info.halo)
               {
                  _loc7_.p1.haloId = _loc4_.info.halo.body;
                  _loc7_.p1.haloFacadeId = HaloManager.getHaloFacade(_loc4_.info.halo.body,_loc4_.info.halo);
               }
            }
            StartGameCmd.P1 = _loc4_.info.p1;
            _loc2_ = _loc4_.info.p2;
            if(_loc2_)
            {
               _loc7_.pMode = 2;
               _loc7_.setP2(UserModelManager.getIns().BuildUserVoByObject(_loc2_,1,_loc4_.info.uid,"role",2,_loc4_.info.name));
               if(_loc4_.info.halo)
               {
                  _loc7_.p2.haloId = _loc4_.info.halo.body;
                  _loc7_.p2.haloFacadeId = HaloManager.getHaloFacade(_loc4_.info.halo.body,_loc4_.info.halo);
               }
            }
            LevelModelManager.getIns().updateLevelHistory(_loc4_.info.dungeon);
         }
         if(GameData.isNewPlayer)
         {
         }
         var pets:PetModelManamger = PetModelManamger.getIns();
         pets.init();
      }
   }
}

