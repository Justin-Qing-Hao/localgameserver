package controllers.battle.teams
{
   import com.wdcgame.engine.core.GameFrame;
   import models.vo.BattleLevelParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamCreateCmd extends SimpleCommand
   {
      
      public function TeamCreateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         facade.sendNotification("cmdCreateBattle",_loc2_);
      }
   }
}

