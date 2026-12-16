package controllers.battle.teams
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import modules.teams.TeamView;
   import modules.teams.TeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamOkCmd extends ModuleCommand
   {
      
      public function CreateTeamOkCmd()
      {
         super();
         "cmdCreateTeamOk";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Vector.<AssetVO> = undefined;
         super.execute(param1);
         _loc2_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("team")];
         facade.registerMediator(new TeamViewMediator(new TeamView(_loc2_,getUILayer() as Sprite,0,0,param1.getBody())));
      }
   }
}

