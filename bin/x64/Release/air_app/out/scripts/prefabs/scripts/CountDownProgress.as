package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import localfix.LocalDemonTowerUI;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.TowerModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   
   public class CountDownProgress extends ComponentBase
   {
      
      public static const ROLE_TOWER:int = 1;
      
      public static const THREE_TEAM:int = 3;
      
      public static const UNION_WAR:int = 4;
      
      private var _objectVo:ObjectVO;
      
      private var _send:Boolean;
      
      private var t:int = 0;
      
      private var type:int;
      
      public function CountDownProgress()
      {
         super();
      }
      
      public function InitType(param1:int) : void
      {
         this.type = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         var level:Object = GameFrame.battleModelManager.levelInfo;
         var duration:int = int(this._objectVo.properties.totalTime);
         if(level.save && level.save.localDemonTower)
         {
            if(duration <= 0)
            {
               duration = int(level.Config.countdown);
            }
            level.isWin = false;
            level.addTime(duration - int(level.time));
            return;
         }
         level.addTime(duration);
      }
      
      private function ttt() : void
      {
         if(!SimpleTextLog.Close)
         {
            this.win();
            ManCreateManager.getIns().StartCreate();
            ApplicationFacade.getInstance().sendNotification("NF_STAGE_CLEAR");
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         super.doIn1Second();
         if(_send)
         {
            this.delStageMonster();
            return;
         }
         if(this.type == 3)
         {
            this.check3();
            return;
         }
         var level:Object = GameFrame.battleModelManager.levelInfo;
         if(level.save && level.save.localDemonTower && level.Config.countdownMode == 1)
         {
            level.isWin = false;
            if(level.time > 0)
            {
               level.addTime(-1);
               if(level.time > 0)
               {
                  return;
               }
            }
         }
         if(GameFrame.battleModelManager.levelInfo.time > 0 || GameFrame.battleModelManager.levelInfo.isWin)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 3)
            {
               t = t + 1;
               if(t > 3)
               {
                  GameFrame.battleModelManager.levelInfo.addTime(-1);
               }
               if(checkOtherDead())
               {
                  this.win();
                  ManCreateManager.getIns().StartCreate();
                  ApplicationFacade.getInstance().sendNotification("NF_STAGE_CLEAR");
               }
            }
            else
            {
               GameFrame.battleModelManager.levelInfo.addTime(-1);
               if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 2)
               {
                  _loc1_ = BattleModelManager.getIns().getAllMonsterDead();
                  if(_loc1_ || GameFrame.battleModelManager.levelInfo.isWin)
                  {
                     this.delStageMonster();
                     this.win();
                  }
               }
            }
         }
         else if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 1)
         {
            GameFrame.battleModelManager.levelInfo.isWin = true;
            this.delStageMonster();
            ApplicationFacade.getInstance().sendNotification("cmdStageClear",null);
            this.win();
            ManCreateManager.getIns().StartCreate();
         }
         else
         {
            _loc2_ = true;
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 3)
            {
               if(checkOtherDead() || GameFrame.battleModelManager.levelInfo.isWin)
               {
                  _loc2_ = false;
                  ManCreateManager.getIns().StartCreate();
                  ApplicationFacade.getInstance().sendNotification("NF_STAGE_CLEAR");
               }
            }
            if(_loc2_)
            {
               over();
            }
         }
      }
      
      private function check3() : void
      {
         if(_send)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.isWin)
         {
            _send = true;
            ManCreateManager.getIns().StartCreate();
         }
      }
      
      private function delStageMonster() : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc1_:CharEntity = null;
         var _loc2_:Vector.<GameObject> = BattleModelManager.getIns().getCamp2();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_)
            {
               _loc1_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc1_ && _loc1_.manConfig.id != 8998 && _loc1_.manConfig.id != 8992)
               {
                  _loc3_.setPosition(new Vector2D(-1000,-1000));
                  ApplicationFacade.getInstance().sendNotification("NF_HIDE_BOSS",_loc1_.userVo);
                  _loc1_.userVo.SetHp(0);
               }
            }
            _loc4_++;
         }
      }
      
      private function win() : void
      {
         if(_send)
         {
            return;
         }
         _send = true;
         this.send(1);
      }
      
      private function send(param1:int) : void
      {
         var win:int;
         var rout:String;
         var param:Object;
         var req:RequestVO;
         if(LocalDemonTowerUI.goal(param1))
         {
            return;
         }
         win = param1;
         rout = "scene.demonTowerHandler.endChallenge";
         param = {
            "win":win,
            "maxCombo":GameFrame.battleModelManager.hitComboMax,
            "killMonsterCnt":GameFrame.battleModelManager.killMonsterCnt,
            "useMagicWeaponCnt":GameFrame.battleModelManager.useMagicWeaponCnt
         };
         req = new RequestVO(rout,param,null,function(param1:*):void
         {
            if(param1.code == 200 && win == 1)
            {
               if(param1.give)
               {
                  TowerModelManager.getIns().addDrops(param1.give);
               }
            }
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",req);
      }
      
      private function over() : void
      {
         if(GameFrame.battleModelManager.levelInfo.Config.type == 11)
         {
            return;
         }
         if(_send)
         {
            return;
         }
         _send = true;
         var _loc1_:Boolean = false;
         if(GameFrame.battleModelManager.levelInfo.Config.countdownMode != 2)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 3)
            {
               _loc1_ = checkOtherDead();
            }
         }
         if(!_loc1_)
         {
            GameFrame.battleModelManager.levelInfo.isOver = true;
            CommandModelManager.missionCompleteFail("countdownprogress");
         }
      }
      
      private function checkOtherDead() : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:UserVO = null;
         var _loc3_:Boolean = true;
         var _loc1_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = UserVO(_loc1_[_loc4_]);
            if(_loc2_ && _loc2_.isMe == false)
            {
               if(_loc2_.isDie == false)
               {
                  _loc3_ = false;
                  break;
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

