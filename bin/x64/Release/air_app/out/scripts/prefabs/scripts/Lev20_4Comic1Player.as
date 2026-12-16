package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import viewers.container.BattleMapBase;
   
   public class Lev20_4Comic1Player extends ComponentBase
   {
      
      private var _isTrans:Boolean;
      
      public function Lev20_4Comic1Player()
      {
         super();
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc5_:int = 0;
         var _loc3_:GameObject = null;
         super.SendMessage(param1,param2);
         if(param1 == "onPlayerComplete")
         {
            this.gameObject.Destroy();
            _loc4_ = GameFrame.battleModelManager.levelInfo.users;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_[_loc5_]);
               if(_loc3_)
               {
                  _loc3_.canOperate = true;
               }
               _loc5_++;
            }
            if(!this._isTrans)
            {
               transfer(2);
            }
         }
         else if(param1 == "onPlay")
         {
            transfer(2);
         }
      }
      
      private function transfer(param1:int) : void
      {
         var _loc6_:GameObject = null;
         var _loc8_:* = null;
         this._isTrans = true;
         var _loc7_:GameObject = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo1.userId,1);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc6_ = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo2.userId,2);
         }
         if(BattleModelManager.getIns().levelInfo.Config.isChapter())
         {
            _loc7_ = BattleModelManager.getIns().getEntityByUserVo(BattleModelManager.getIns().levelInfo.users[0]);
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
         var _loc10_:int = _loc5_.screen - _loc4_.screen;
         while(_loc10_ > 0)
         {
            BattleMapBase.Ins.GotoNextScreen();
            _loc10_--;
         }
         var _loc9_:int = 10;
         while(_loc9_ > 0)
         {
            Camera2.Ins.advanceTime(GameFrame.PerTime);
            _loc9_--;
         }
      }
   }
}

