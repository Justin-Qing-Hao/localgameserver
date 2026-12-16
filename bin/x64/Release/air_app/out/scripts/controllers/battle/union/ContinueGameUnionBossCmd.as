package controllers.battle.union
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.frame.MediatorBase;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.Debug;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.UserVO;
   import modules.resurrection.ResurrectionUnionBossView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ContinueGameUnionBossCmd extends ModuleCommand
   {
      
      public function ContinueGameUnionBossCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:UserVO = param1.getBody() as UserVO;
         "CMD_CONTINUE_GAME_UNION_BOSS";
         Debug.Log("CMD_CONTINUE_GAME_UNION_BOSS");
         var _loc4_:BattleLevelParam = BattleModelManager.getIns().levelInfo as BattleLevelParam;
         var _loc6_:int = 1;
         if(GameFrame.battleModelManager.levelInfo.isP2)
         {
            _loc6_ = 2;
         }
         var _loc2_:ReviveParam = new ReviveParam(true,GameFrame.battleModelManager.levelInfo.isP2,false,101001001,_loc6_,-1,false,false);
         _loc2_.SetReviveP(0);
         var _loc5_:Vector.<AssetVO> = new Vector.<AssetVO>();
         _loc5_.push(ResourceManager.getIns().getAssetVO("unionBossBattle"));
         var _loc7_:ResurrectionUnionBossView = new ResurrectionUnionBossView(_loc5_,getGameLayer() as Sprite,0,0,_loc2_);
         facade.registerMediator(new MediatorBase("ResurrectionUnionBossViewMediator",_loc7_));
         _loc7_.x = 940 / 2;
         _loc7_.y = 590 / 2;
      }
   }
}

