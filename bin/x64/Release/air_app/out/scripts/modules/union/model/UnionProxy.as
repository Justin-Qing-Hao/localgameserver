package modules.union.model
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.utils.StringFilter;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   
   public class UnionProxy extends RequestProxy
   {
      
      public static const NAME:String = "UnionProxy";
      
      private var time:ITime;
      
      public function UnionProxy(param1:String = null, param2:Object = null)
      {
         super("UnionProxy",param2);
      }
      
      public function getUnionInfo(param1:Object) : void
      {
         sendMessage("league.leagueHandler.getLeagueInfo",getUnionInfoBack,param1);
      }
      
      private function getUnionInfoBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("GET_UNION_INFO");
      }
      
      public function create(param1:Object) : void
      {
         if(StringFilter.containsFilter(String(param1)))
         {
            CreateComponent.createAutoWarnBar("有敏感字符");
            return;
         }
         if(param1 == "")
         {
            CreateComponent.createAutoWarnBar("联盟名字不能为空");
            return;
         }
         if(getBagItemNum(CommonConfig.createUnionProp) >= 1)
         {
            sendMessage("scene.leagueHandler.createLeague",createBack,{"name":param1});
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.createUnionProp,
               "backFun":sendMessage,
               "params":["scene.leagueHandler.createLeague",createBack,{"name":param1}]
            });
         }
      }
      
      private function createBack(param1:Object) : void
      {
         alert(0,"恭喜联盟创建成功");
         UnionManager.getIns().initData({"league":param1.self});
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("scene.leagueHandler.createLeague");
      }
      
      public function devote(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.leagueDevote",devoteBack,param1);
      }
      
      private function devoteBack(param1:Object) : void
      {
         alert(0,"贡献成功");
         EveryWeekSetting.getIns().initData(param1);
         UnionManager.getIns().updateDevote(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      public function reDevote(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.leagueRedevote",devoteBack,param1);
      }
      
      public function list(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.getLeagueList",listBack,param1);
      }
      
      private function listBack(param1:Object) : void
      {
         UnionManager.getIns().pushUnionList(param1);
         facade.sendNotification("GET_UNION_INFO");
      }
      
      public function listVitality(param1:Object) : void
      {
         var _loc2_:int = countdown * 100;
         if(getTimerCountDown("listVitality",_loc2_).time == _loc2_)
         {
            sendMessage("scene.leagueHandler.getVitalityRank",listVitalityBack,param1);
         }
         else
         {
            facade.sendNotification("GET_UNION_INFO");
         }
      }
      
      private function listVitalityBack(param1:Object) : void
      {
         UnionManager.getIns().pushUnionListVitality(param1);
         facade.sendNotification("GET_UNION_INFO");
      }
      
      public function listRecommend(param1:Object) : void
      {
         var _loc2_:int = countdown * 2;
         if(getTimerCountDown("listRecommend",_loc2_).time == _loc2_)
         {
            sendMessage("scene.leagueHandler.getRecommendList",listRecommendBack,param1);
         }
         else
         {
            facade.sendNotification("GET_UNION_INFO");
         }
      }
      
      private function listRecommendBack(param1:Object) : void
      {
         UnionManager.getIns().pushUnionListRecommend(param1);
         facade.sendNotification("GET_UNION_INFO");
      }
      
      public function recommend(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.recommend",recommendBack,param1);
      }
      
      private function recommendBack(param1:Object) : void
      {
         alert(0,"推荐成功");
         UnionManager.getIns().myUnionInfo.recommendTime = param1.recommendTime;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
      }
      
      public function applyList(param1:Object) : void
      {
         if(getTimerCountDown("applyList",countdown).time == countdown)
         {
            sendMessage("scene.leagueHandler.getApplyForLeagueList",applyListBack,param1);
         }
         else
         {
            facade.sendNotification("GET_APPLY_LIST");
         }
      }
      
      private function applyListBack(param1:Object) : void
      {
         UnionManager.getIns().setApplyList(param1);
         facade.sendNotification("GET_APPLY_LIST");
      }
      
      public function applyToJoin(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.applyForJoinLeague",applyToJoinBack,param1);
      }
      
      private function applyToJoinBack(param1:Object) : void
      {
         alert(0,"申请成功");
      }
      
      public function applyToRepeal(param1:Object) : void
      {
         sendMessage("",applyToRepealBack,param1);
      }
      
      private function applyToRepealBack(param1:Object) : void
      {
      }
      
      public function applyToDo(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.processApplyForLeague",applyToDoBack,param1);
      }
      
      private function applyToDoBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
      }
      
      public function setJob(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeJob",setJobBack,param1);
      }
      
      private function setJobBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function setNotice(param1:Object) : void
      {
         sendMessage("league.leagueHandler.changeAnnouncement",setNoticeBack,param1);
      }
      
      private function setNoticeBack(param1:Object) : void
      {
         alert(0,"公告修改成功");
         UnionManager.getIns().initMyUnion(param1);
      }
      
      public function exit(param1:Object) : void
      {
         var data:Object = param1;
         againSure(215).backFunction = (function():*
         {
            var backFun:Function;
            return backFun = function():void
            {
               sendMessage("scene.leagueHandler.leaveLeague",exitBack,data);
            };
         })();
      }
      
      private function exitBack(param1:Object) : void
      {
         alert(0,"成功退出联盟");
         UnionManager.getIns().unionExit();
         facade.sendNotification("CLOSE_UNION");
         facade.sendNotification("UPDATE_UNION_JOIN_LEAVE");
      }
      
      public function kick(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.kickoutLeague",kickBack,param1);
      }
      
      private function kickBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function welfare(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.getLeagueRewardNew",welfareBack,param1);
      }
      
      private function welfareBack(param1:Object) : void
      {
         alert(0,"领取成功");
         BuffSceneManager.getIns().setParam(param1);
         BuffSceneManager.getIns().initData(param1.buffs);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function unfreeze(param1:Object) : void
      {
         var data:Object = param1;
         if(CommonConfig.unionThaw <= playerInfo.pointTicket)
         {
            againSure(216).backFunction = (function():*
            {
               var backFun:Function;
               return backFun = function():void
               {
                  sendMessage("scene.leagueHandler.unfreeze",unfreezeBack,data);
               };
            })();
         }
         else
         {
            alert(49);
         }
      }
      
      private function unfreezeBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         alert(0,"成功解冻联盟");
      }
      
      public function removeAllApply(param1:Object) : void
      {
         var data:Object = param1;
         if(UnionManager.getIns().getApplyList().length > 0)
         {
            againSure(0,"是否拒绝全部申请？").backFunction = (function():*
            {
               var backFunction:Function;
               return backFunction = function():void
               {
                  sendMessage("scene.leagueHandler.removeAllApplyForLeague",removeAllApplyBack,data);
               };
            })();
         }
      }
      
      private function removeAllApplyBack(param1:Object) : void
      {
         UnionManager.getIns().getApplyList().length = 0;
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function seekUnion(param1:Object) : void
      {
         sendMessage("league.leagueHandler.searchLeague",seekUnionBack,param1);
      }
      
      private function seekUnionBack(param1:Object) : void
      {
         Unify.arraySortByParam(param1.rows,"exp",true);
         facade.sendNotification("league.leagueHandler.searchLeague",param1);
      }
      
      public function rename(param1:Object) : void
      {
         if(getBagItemNum(CommonConfig.renameUnionProp) >= 1)
         {
            sendMessage("scene.leagueHandler.changeLeagueName",renameBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.renameUnionProp,
               "backFun":sendMessage,
               "params":["scene.leagueHandler.changeLeagueName",renameBack,param1]
            });
         }
      }
      
      private function renameBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("GET_UNION_INFO");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
      }
      
      public function introduceSet(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeLeagueIntroduction",introduceSetBack,param1);
      }
      
      private function introduceSetBack(param1:Object) : void
      {
         alert(0,"设置成功");
      }
      
      public function setLimit(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeLeagueApplyForSetting",setLimitBack,param1);
      }
      
      private function setLimitBack(param1:Object) : void
      {
         alert(0,"设置成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function checkLimit(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeLeagueIntroduction",checkLimitBack,param1);
      }
      
      private function checkLimitBack(param1:Object) : void
      {
         alert(0,"设置成功");
      }
      
      public function getLog(param1:Object) : void
      {
         if(getTimerCountDown("getLog",countdown).time == countdown)
         {
            sendMessage("scene.leagueHandler.getLeagueLog",getLogBack,param1);
         }
         else
         {
            facade.sendNotification("UPDATE_LIST");
         }
      }
      
      private function getLogBack(param1:Object) : void
      {
         UnionManager.getIns().setLogList(param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function getLeaveMessage(param1:Object) : void
      {
         if(getTimerCountDown("getLeaveMessage",countdown).time == countdown)
         {
            sendMessage("scene.leagueHandler.getAllLeaveWord",getLeaveMessageBack,param1);
         }
         else
         {
            facade.sendNotification("UPDATE_LIST");
         }
      }
      
      private function getLeaveMessageBack(param1:Object) : void
      {
         UnionManager.getIns().setMessageList(param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function setLeaveMessage(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.leaveWord",setLeaveMessageBack,param1);
      }
      
      private function setLeaveMessageBack(param1:Object) : void
      {
         UnionManager.getIns().pushMessage(param1.message);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function deleteMessage(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.removeLeaveWord",getDeleteMessage,param1);
      }
      
      private function getDeleteMessage(param1:Object) : void
      {
         alert(0,"删除成功");
         UnionManager.getIns().updateMessage(param1.val);
         facade.sendNotification("UPDATE_MESSAGE");
      }
      
      public function whBuy(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.buyItem",whBuyBack,param1);
      }
      
      public function whBuyByUnionMoney(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.buyItemByUnionMoney",whBuyBack,param1);
      }
      
      private function whBuyBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("error"))
         {
            alert(0,param1.error);
         }
         EveryDaySetting.getIns().initData(param1);
         UnionManager.getIns().setWarehouse(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_WAREHOUSE");
      }
      
      public function whSell(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.sellItem",whSellBack,param1);
      }
      
      private function whSellBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         UnionManager.getIns().setWarehouse(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_WAREHOUSE");
      }
      
      public function getWhLog(param1:Object) : void
      {
         if(getTimerCountDown("getWhLog",countdown).time == countdown)
         {
            sendMessage("scene.leagueHandler.getWarehouseLog",getWhLogBack,param1);
         }
         else
         {
            facade.sendNotification("UPDATE_WAREHOUSE");
         }
      }
      
      private function getWhLogBack(param1:Object) : void
      {
         UnionManager.getIns().setWhLogList(param1);
         facade.sendNotification("UPDATE_WAREHOUSE");
      }
      
      public function getWhGet(param1:Object) : void
      {
         if(getTimerCountDown("getWhGet",countdown).time == countdown)
         {
            sendMessage("league.leagueHandler.getLeagueWarehouse",getWhGetBack,param1);
         }
         else
         {
            facade.sendNotification("UPDATE_WAREHOUSE");
         }
      }
      
      private function getWhGetBack(param1:Object) : void
      {
         UnionManager.getIns().setWarehouse(param1);
         facade.sendNotification("UPDATE_WAREHOUSE");
      }
      
      public function blackList(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.getLeagueApplyForBlockList",blackListBack,param1);
      }
      
      private function blackListBack(param1:Object) : void
      {
         facade.sendNotification("GET_BLACK_LIST",param1.list);
      }
      
      public function blackListApply(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.unblockLeagueApplyFor",blackListApplyBack,param1);
      }
      
      private function blackListApplyBack(param1:Object) : void
      {
         facade.sendNotification("GET_BLACK_LIST",param1.targetId);
      }
      
      public function setTrainess(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeLeagueJobSetting",setTrainessBack,param1);
      }
      
      private function setTrainessBack(param1:Object) : void
      {
         alert(0,"设置成功");
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function setBuyNumber(param1:Object) : void
      {
         sendMessage("league.leagueHandler.setJobBuyItemLimit",setBuyNumberBack,param1);
      }
      
      private function setBuyNumberBack(param1:Object) : void
      {
         alert(0,"设置成功");
         if(param1.jobSetting)
         {
            UnionManager.getIns().myUnionInfo.jobSetting = param1.jobSetting;
         }
      }
   }
}

