package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.geom.Point;
   import models.GameData;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import prefabs.scripts.MonsterEntity;
   
   public class E8998 extends MonsterEntity
   {
      
      public function E8998(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         8300801;
         8300901;
         BuffManager.getIns().createBuffs(8300801,this,this);
         BuffManager.getIns().createBuffs(8300901,this,this);
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         var _loc4_:Boolean = false;
         if(param1 && param1.skillConfig && param1.skillConfig.owner == "weaponSpirit")
         {
            return false;
         }
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.difficult == 2 || GameFrame.battleModelManager.levelInfo.Config.difficult == 4 || GameFrame.battleModelManager.levelInfo.Config.difficult == 41)
            {
               _loc4_ = true;
               if(param2 && param2.userVo.isMe == false)
               {
                  _loc4_ = false;
               }
               return _loc4_;
            }
         }
         return super.isCanHurtBy(param1,param2,param3);
      }
      
      override public function ToPlayDead() : void
      {
         var drops:Array;
         var self:E8998;
         var rqvo:RequestVO;
         var useOld:int = 1;
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
            {
               useOld = 2;
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.isSingleThree() || GameFrame.battleModelManager.levelInfo.Config.difficult == 4 || GameFrame.battleModelManager.levelInfo.Config.difficult == 41)
            {
               useOld = 3;
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
            {
               useOld = 4;
            }
         }
         if(useOld == 1)
         {
            super.ToPlayDead();
         }
         else if(useOld == 2)
         {
            drops = TowerModelManager.getIns().currDrops;
            SimpleTextLog.getIns().log2("drops.length=");
            if(drops)
            {
               SimpleTextLog.getIns().log2("drops.length=" + drops.length);
            }
            if(drops && drops.length > 0)
            {
               setCurrentState("dead2");
            }
            else
            {
               setCurrentState("dead1");
            }
         }
         else if(useOld == 3)
         {
            self = this;
            rqvo = new RequestVO("scene.copyHandler.getDungeonTreasureDrop",{});
            rqvo.alwaycallBackFunc = function(param1:Object):void
            {
               var _loc2_:Array = null;
               SimpleTextLog.getIns().log("e8998 获取共享宝箱掉落------------->",JSON.stringify(param1));
               EveryDaySetting.getIns().initData(param1);
               var _loc3_:Boolean = false;
               if(self.deleted || self.gameObject && self.gameObject.deleted)
               {
                  _loc3_ = true;
               }
               if(param1.hasOwnProperty("drop"))
               {
                  _loc2_ = param1.drop;
                  if(_loc2_.length == 0)
                  {
                     CreateComponent.createAutoWarnBar("没奖励",3,829);
                     if(!_loc3_)
                     {
                        setCurrentState("dead1");
                     }
                  }
                  else if(!_loc3_)
                  {
                     setCurrentState("dead2");
                  }
               }
               else if(!_loc3_)
               {
                  setCurrentState("dead1");
               }
               self.drop(param1);
               if(param1.hasOwnProperty("consume"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",param1);
               }
            };
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",rqvo);
         }
         else if(useOld == 4)
         {
            GameFrame.battleModelManager.levelInfo.hasReward = false;
            self = this;
            rqvo = new RequestVO("scene.copyHandler.getDungeonTreasureDrop",{});
            rqvo.alwaycallBackFunc = function(param1:Object):void
            {
               var _loc2_:Array = null;
               SimpleTextLog.getIns().log("获取共享宝箱掉落------------->",JSON.stringify(param1));
               EveryDaySetting.getIns().initData(param1);
               Unify.saveLogToSever({
                  "uid":GameData.uid,
                  "getDungeonTreasureDrop":param1
               });
               if(param1.hasOwnProperty("drop"))
               {
                  _loc2_ = param1.drop;
                  if(_loc2_.length == 0)
                  {
                     CreateComponent.createAutoWarnBar("没奖励",3,829);
                     setCurrentState("dead1");
                  }
                  else
                  {
                     GameFrame.battleModelManager.levelInfo.hasReward = true;
                     setCurrentState("dead2");
                  }
               }
               else
               {
                  setCurrentState("dead1");
               }
               self.drop(param1);
            };
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",rqvo);
         }
      }
      
      private function drop(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:DropVO = null;
         var _loc3_:int = 0;
         var _loc7_:DropParamBase = null;
         if(param1.hasOwnProperty("drop"))
         {
            _loc4_ = param1.drop;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc6_];
               if(_loc5_)
               {
                  _loc2_ = new DropVO();
                  _loc2_.buildFromObject(_loc5_);
                  _loc3_ = _loc6_;
                  if(_loc5_.hasOwnProperty("dropIndex"))
                  {
                     _loc3_ = int(_loc5_.dropIndex);
                  }
                  _loc2_.index = _loc3_;
                  _loc2_.DropIndex = _loc3_;
                  _loc7_ = new DropParamBase(_loc2_,this.gameObject.Position,this.gameObject.localToGlobal(new Point()),UserModelManager.getIns().playerUserVo1.userId);
                  ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc7_);
               }
               _loc6_++;
            }
         }
      }
      
      override protected function deadFade() : void
      {
         var _loc1_:Boolean = true;
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
            {
               _loc1_ = false;
            }
         }
         if(_loc1_)
         {
            super.deadFade();
         }
      }
   }
}

