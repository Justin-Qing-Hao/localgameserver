package controllers.battle.teams
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import models.vo.LevelResultParam;
   import modules.teams.ShowTeamView;
   import modules.teams.ShowTeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowTeamCmd extends ModuleCommand
   {
      
      public function ShowTeamCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Vector.<AssetVO> = undefined;
         var _loc2_:LevelResultParam = param1.getBody() as LevelResultParam;
         _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("team")];
         facade.registerMediator(new ShowTeamViewMediator(new ShowTeamView(_loc3_,getUILayer() as Sprite,0,0,_loc2_)));
      }
   }
}

