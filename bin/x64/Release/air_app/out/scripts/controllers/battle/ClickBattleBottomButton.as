package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.frame.ApplicationFacade;
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.PetBrawlManager;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClickBattleBottomButton extends SimpleCommand
   {
      
      private var moduleNames:Dictionary = new Dictionary();
      
      public function ClickBattleBottomButton()
      {
         super();
         moduleNames["btn_bb"] = "backpack";
         moduleNames["btn_fb"] = "magicWeapon";
         moduleNames["btn_lc"] = "petHorse";
         moduleNames["btn_zz"] = "skill";
         moduleNames["btn_sz"] = "systemSet";
         moduleNames["btn_xf"] = "heartMedical";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         var _loc6_:String = null;
         var _loc7_:WarnBar = null;
         var _loc3_:BattleLevelParam = null;
         "CMD_CLICK_BATTLE_BOTTOM_BUTTON";
         if(GameData.playerPos == "battle")
         {
            _loc5_ = param1.getBody().name;
            _loc4_ = moduleNames[_loc5_];
            _loc2_ = checkModuleIsOpen();
            if(_loc5_ == "btn_lc")
            {
               if(PetHorseManager.getIns().getPetNames().length == 0)
               {
                  CreateComponent.createAutoWarnBar("你还没有灵宠");
                  return;
               }
            }
            if(_loc5_ == "btn_exit")
            {
               if(GameFrame.battleModelManager.levelInfo.Config.isPvP() || GameFrame.battleModelManager.levelInfo.Config.isPvP2())
               {
                  this.exit();
               }
               if(GameFrame.battleModelManager.levelInfo.Config.islh())
               {
                  NewBattleHander.getIns().exit(true);
                  ApplicationFacade.getInstance().removeMediator("GameOverMediator");
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isWorldBoss())
               {
                  if(HandWorldBossInfoCmd.BattleResponse.Boss.hp > 0)
                  {
                     _loc6_ = ItemVoManager.getIns().getTipsContentById(737);
                     _loc7_ = CreateComponent.createWarnBar(_loc6_);
                     _loc7_.newAddEventListener("sure",this.onWarn);
                  }
                  else
                  {
                     this.exit();
                  }
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai())
               {
                  _loc3_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
                  if(_loc3_.isPetLeiTai && _loc3_.isPetLeiTaiSee)
                  {
                     CommandModelManager.exitBattle();
                     ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                     CommandModelManager.gtoToLastTown(14);
                  }
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isPetBrawl())
               {
                  PetBrawlManager.getIns().exit();
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isUnionWar())
               {
                  CommandModelManager.exitBattle();
                  ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                  CommandModelManager.gtoToLastTown(19);
               }
               return;
            }
            if(_loc2_ == "" || _loc2_ == _loc4_)
            {
               facade.sendNotification("CMD_CREATE_MODULE",null,_loc4_);
            }
         }
      }
      
      private function exit() : void
      {
         CommandModelManager.exitBattle();
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         CommandModelManager.gtoToLastTown();
      }
      
      private function checkModuleIsOpen() : String
      {
         var _loc1_:String = null;
         for(var _loc2_:String in moduleNames)
         {
            _loc1_ = moduleNames[_loc2_];
            if(facade.hasMediator(_loc1_))
            {
               return _loc1_;
            }
         }
         return "";
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         if(param1.type == "sure")
         {
            this.exit();
         }
      }
   }
}

