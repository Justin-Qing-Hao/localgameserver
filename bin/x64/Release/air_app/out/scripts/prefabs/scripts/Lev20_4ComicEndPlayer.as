package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.GateWayParam;
   import viewers.container.BattleMapBase;
   
   public class Lev20_4ComicEndPlayer extends ComponentBase
   {
      
      public function Lev20_4ComicEndPlayer()
      {
         super();
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         var _loc8_:Vector.<UserVOBase> = undefined;
         var _loc11_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:* = null;
         var _loc5_:GateWayParam = null;
         super.SendMessage(param1,param2);
         if(param1 == "onPlayerComplete")
         {
            _loc8_ = GameFrame.battleModelManager.levelInfo.users;
            _loc11_ = 0;
            while(_loc11_ < _loc8_.length)
            {
               _loc4_ = GameFrame.battleModelManager.getEntityByUserVo(_loc8_[_loc11_]);
               if(_loc4_)
               {
                  _loc4_.canOperate = true;
               }
               _loc11_++;
            }
            this.gameObject.Destroy();
            _loc3_ = true;
            if(this.gameObject.objectVo.properties.hasOwnProperty("exitBattle"))
            {
               _loc3_ = Boolean(this.gameObject.objectVo.properties.exitBattle);
            }
            if(_loc3_)
            {
               CommandModelManager.exitBattle();
               CommandModelManager.gtoToLastTown();
            }
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isNewPlayer)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_FINISH_NEW_BATTLE");
            }
            _loc10_ = false;
            if(this.gameObject.objectVo.properties.hasOwnProperty("showGameOver"))
            {
               _loc10_ = Boolean(this.gameObject.objectVo.properties.showGameOver);
               if(_loc10_)
               {
                  _loc9_ = 1;
                  _loc12_ = 0;
                  _loc7_ = 0;
                  _loc5_ = new GateWayParam(_loc9_,_loc12_,_loc6_,false);
                  ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc5_);
               }
            }
         }
         else if(param1 == "onPlay")
         {
         }
      }
      
      private function transfer(param1:int) : void
      {
         var _loc6_:GameObject = null;
         var _loc8_:* = null;
         var _loc7_:GameObject = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo1.userId,1);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc6_ = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo2.userId,2);
         }
         var _loc4_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.getCurrScreenRangeConfigVO();
         var _loc5_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.getScreenRangeConfigVOByScreenId(param1);
         var _loc2_:Vector2D = new Vector2D();
         if(_loc7_)
         {
            _loc2_.x = _loc5_.x + _loc5_.width / 2;
            _loc2_.y = _loc7_.Position.y - 20;
         }
         var _loc3_:Vector2D = new Vector2D();
         if(_loc6_)
         {
            _loc3_.x = _loc5_.x + _loc5_.width / 2;
            _loc3_.y = _loc6_.Position.y - 20;
         }
         if(_loc7_)
         {
            _loc7_.setPosition(_loc2_);
         }
         if(_loc6_)
         {
            _loc6_.setPosition(_loc3_);
         }
         var _loc9_:int = _loc5_.screen - _loc4_.screen;
         while(_loc9_ > 0)
         {
            BattleMapBase.Ins.GotoNextScreen();
            _loc9_--;
         }
      }
   }
}

