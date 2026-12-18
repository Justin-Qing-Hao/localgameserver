package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.net.SimulateServerFrame;
   import flash.utils.setTimeout;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   
   public class StageClearCmd extends SimpleCommand
   {
      
      public static var Sended:Boolean;
      
      public function StageClearCmd()
      {
         super();
         "cmdStageClear";
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         if(Sended)
         {
            return;
         }
         Sended = true;
         if(param1.getBody() && param1.getBody().otherExit == true && param1.getType() == "otherD")
         {
            CreateComponent.createAutoWarnBar("对方已逃跑");
            setTimeout(start,2000);
         }
         else
         {
            start();
         }
      }
      
      private function start() : void
      {
         var towerLevel:Object = GameFrame.battleModelManager.levelInfo;
         if(towerLevel && towerLevel.save && towerLevel.save.localDemonTower && towerLevel.Config.countdownMode == 1 && towerLevel.time > 0)
         {
            return;
         }
         SimulateServerFrame.getIns().Slow();
         BattleMapBase.Ins.showSlowEff();
         facade.sendNotification("NF_STAGE_CLEAR");
         if(GameFrame.battleModelManager.levelInfo)
         {
            GameFrame.battleModelManager.levelInfo.isShowStageClear = true;
            GameFrame.battleModelManager.levelInfo.isWin = true;
         }
      }
   }
}

