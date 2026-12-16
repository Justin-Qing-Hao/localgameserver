package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import modules.resurrection.ResurrectionView;
   import modules.resurrection.ResurrectionViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateResurrectionCmd extends ModuleCommand
   {
      
      public function CreateResurrectionCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Vector.<AssetVO> = undefined;
         var _loc4_:ResurrectionView = null;
         super.execute(param1);
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer == false && GameFrame.battleModelManager.levelInfo.isP2)
         {
            CommandModelManager.pause();
         }
         var _loc2_:ReviveParam = param1.getBody() as ReviveParam;
         if(_loc2_.Type == 5)
         {
            _loc2_.SetReviveP(0);
            ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_loc2_);
            GameFrame.battleModelManager.levelInfo.isReviving = false;
         }
         else
         {
            _loc3_ = new Vector.<AssetVO>();
            _loc3_.push(ResourceManager.getIns().getAssetVO("resurrection"));
            _loc4_ = new ResurrectionView(_loc3_,getGameLayer() as Sprite,0,0,_loc2_);
            facade.registerMediator(new ResurrectionViewMediator("ResurrectionViewMediator",_loc4_));
            _loc4_.x = 940 / 2;
            _loc4_.y = 590 / 2;
         }
      }
   }
}

