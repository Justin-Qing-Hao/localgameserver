package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import models.vo.LevelResultParam;
   import modules.Overs.GameOverMediator;
   import modules.Overs.GameOverView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameOverCmd extends ModuleCommand
   {
      
      public function GameOverCmd()
      {
         super();
         "CMD_GAMEOVER";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Vector.<AssetVO> = undefined;
         var _loc2_:LevelResultParam = param1.getBody() as LevelResultParam;
         _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("gameOver")];
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(_loc2_.win)
            {
               if(GameFrame.battleModelManager.levelInfo.Config.isFu() || GameFrame.battleModelManager.levelInfo.Config.isLu() || GameFrame.battleModelManager.levelInfo.Config.isShou())
               {
                  _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("gameWinFu")];
               }
               else
               {
                  _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("gameWin")];
               }
            }
            if(GameFrame.battleModelManager.levelInfo.Config.isPvP2())
            {
               _loc3_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("pvp2over")];
            }
         }
         if(!facade.hasMediator("GameOverMediator"))
         {
            facade.registerMediator(new GameOverMediator(new GameOverView(_loc3_,getUILayer() as Sprite,0,0,_loc2_)));
         }
      }
   }
}

