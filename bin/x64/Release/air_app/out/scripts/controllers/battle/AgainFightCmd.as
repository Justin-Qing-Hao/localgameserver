package controllers.battle
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.EventManager;
   import flash.utils.setTimeout;
   import localfix.LocalActivityUI;
   import localfix.LocalDailyUI;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.DungeonGradeProxy;
   import models.vo.GateWayParam;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.module.ItemVoManager;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   import models.vo.RequestVO;
   public class AgainFightCmd extends SimpleCommand
   {
      
      private var lev:LevelConfigVO;
      
      private var YB:Number;
      
      private var type:String;
      
      private var removeCreateTeamProxy:CreateTeamProxy;
      
      public function AgainFightCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LocalDailyUI.nativeAgain(param1))
         {
            return;
         }
         if(LocalActivityUI.replay(param1,facade))
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc8_:DungeonTreasureShareVo = null;
         var _loc5_:CreateTeamProxy = null;
         "CMD_AGAIN_FIGHT";
         lev = ItemVoManager.getIns().getLevelConfigVo(int(param1.getBody()));
         if(lev.difficult == 1 && lev.id % 10 != 0 && lev.id >= 30010 && lev.id < 30900)
         {
            lev = ItemVoManager.getIns().getLevelConfigVo(int(lev.id / 10) * 10);
         }
         YB = int(lev.consume_count);
         type = param1.getType();
         if(lev.difficult == 2 || lev.difficult == 4 || lev.difficult == 41)
         {
            _loc2_ = DungeonGradeProxy.getConfigById(lev.id).treasureShareId;
            _loc8_ = Unify.vo(_loc2_,"DungeonTreasureShare");
            _loc5_ = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
            if(!_loc5_)
            {
               _loc5_ = new CreateTeamProxy();
               facade.registerProxy(_loc5_);
               this.removeCreateTeamProxy = _loc5_;
            }
            _loc5_.BuyEm({
               "dungeonId":_loc8_.id,
               "id":_loc8_.id,
               "money":_loc8_.purchaseTicket
            },this.onBuyEmBack,this.onFailBuyEm);
            return;
         }
         if(YB > UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
         {
            CreateComponent.createAutoWarnBar("点券不足");
            if(type == "fromBattleRePlay")
            {
               setTimeout(toExitbattle,2000);
            }
            return;
         }
         var _loc4_:String = "";
         var _loc6_:String = "";
         if(lev.id == 200101)
         {
            _loc6_ = "     ";
            _loc4_ = "<br>（原有掉宝率加成将被新获得的掉宝率加成替换）";
         }
         else if(lev.id == 2020)
         {
            _loc6_ = "    ";
            _loc4_ = "<br>（原有的灵魂加成将被新获得的灵魂加成替换）";
         }
         else if(lev.id == 2046)
         {
            _loc6_ = "    ";
            _loc4_ = "<br>（原有的经验加成将被新获得的经验加成替换）";
         }
         var _loc3_:String = "点券再次挑战";
         var _loc7_:WarnBar = CreateComponent.createWarnBar(_loc6_ + "你确定花费" + YB + _loc3_ + lev.name + "吗？" + _loc4_,-1,false,false,false,toExitbattle);
         _loc7_.newAddEventListener("sure",onWarnBar);
         if(type == "fromBattleRePlay")
         {
            _loc7_.cancelFunction = toExitbattle;
         }
         else if(type == "fromSetReplay")
         {
            _loc7_.cancelFunction = toExitbattle2;
         }
         else if(type == "fromGMRePlay")
         {
            _loc7_.cancelFunction = toExitbattle;
         }
      }
      
      private function onFailBuyEm() : void
      {
         if(this.removeCreateTeamProxy)
         {
            facade.removeProxy("CreateTeamProxy");
         }
         this.toExitbattle();
      }
      
      private function onBuyEmBack(param1:Object) : void
      {
         var _loc4_:GateWayParam = null;
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         if(this.removeCreateTeamProxy)
         {
            facade.removeProxy("CreateTeamProxy");
         }
         if(type == "fromBattleRePlay" || type == "fromSetReplay")
         {
            if(param1.code != 200)
            {
               setTimeout(toExitbattle,2000);
            }
            else
            {
               if(lev.difficult == 2 || lev.difficult == 1 || lev.difficult == 4 || lev.difficult == 41)
               {
                  LevelModelManager.getIns().getRecordById(lev.id).addDailyCount(1);
               }
               _loc4_ = new GateWayParam(4,lev.id,null,false);
               facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc4_);
            }
         }
         else if(type == "fromGMRePlay")
         {
            if(param1.code == 200)
            {
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().pMode;
               _loc2_ = false;
               if(lev.isHetiBattle())
               {
                  _loc3_ = 1;
                  _loc2_ = true;
                  EventManager.emit("evt_buyComplete",{"levelCfg":lev});
               }
               if(!_loc2_)
               {
                  CommandModelManager.goToBattle(lev.id,_loc3_,false,1,null);
               }
            }
         }
         facade.sendNotification("CLOSE_MODULE");
      }
      
      private function onBuyShareBoxBack(param1:Object) : void
      {
         var _loc2_:GateWayParam = null;
         if(type == "fromBattleRePlay" || type == "fromSetReplay")
         {
            _loc2_ = new GateWayParam(4,lev.id,null,false);
            facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc2_);
         }
         facade.sendNotification("CLOSE_MODULE");
      }
      
      private function toExitbattle() : void
      {
         if(type == "fromBattleRePlay" || type == "fromSetReplay")
         {
            CommandModelManager.exitBattle();
            CommandModelManager.gtoToLastTown();
         }
      }
      
      private function toExitbattle2() : void
      {
         CommandModelManager.resume();
      }
      
      private function onElitePaid(reply:Object) : void
      {
         if(reply.code != 200)
         {
            if(type == "fromSetReplay") CommandModelManager.resume();
            return;
         }
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = reply.ticket;
         LevelModelManager.getIns().getRecordById(lev.id).dailyCount = reply.dungeon.dailyCount;
         facade.sendNotification("UPDATE_ITEM",reply.dungeon);
         if(type == "fromBattleRePlay" || type == "fromSetReplay")
         {
            facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",new GateWayParam(4,lev.id,null,false));
         }
         else
         {
            CommandModelManager.goToBattle(lev.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         }
         facade.sendNotification("CLOSE_MODULE");
      }

      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc2_:GateWayParam = null;
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         _loc3_.newRemoveEventListener("sure",onWarnBar);
         if(lev.difficult == 1)
         {
            var request:RequestVO = new RequestVO("scene.copyHandler.copyBuyCount",{"dungeonId":lev.id},null,onElitePaid);
            facade.sendNotification("cmdRequestServer",request);
            return;
         }
         if(type == "fromBattleRePlay" || type == "fromSetReplay")
         {
            if(lev.difficult == 2 || lev.difficult == 1)
            {
               LevelModelManager.getIns().getRecordById(lev.id).addDailyCount(1);
            }
            _loc2_ = new GateWayParam(4,lev.id,null,false);
            facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc2_);
         }
         else if(type == "fromGMRePlay")
         {
            CommandModelManager.goToBattle(lev.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         }
         else
         {
            CommandModelManager.goToBattle(lev.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         }
         facade.sendNotification("CLOSE_MODULE");
      }
   }
}

