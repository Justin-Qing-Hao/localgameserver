package controllers.battle.teams
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import modules.teams.CreateTeamView;
   import modules.teams.CreateTeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamCmd extends ModuleCommand
   {
      
      public function CreateTeamCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Vector.<AssetVO> = undefined;
         _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("team")];
         var _loc2_:CreateTeamView = new CreateTeamView(_loc3_,getUILayer() as Sprite);
         facade.registerMediator(new CreateTeamViewMediator(_loc2_));
         addChild(_loc2_);
      }
   }
}

