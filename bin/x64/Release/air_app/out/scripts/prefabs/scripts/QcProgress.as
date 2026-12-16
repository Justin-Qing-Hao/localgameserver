package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMapBase;
   
   public class QcProgress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var _send:Boolean;
      
      private var lastSecondBossSkill:Number;
      
      private var _boss:CharEntity;
      
      private var _releaseSkill:Boolean;
      
      private var _releaseTime:Number = 0;
      
      public function QcProgress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         var _loc1_:Number = Number(this._objectVo.properties.totalTime);
         if(this._objectVo.properties.hasOwnProperty("useLevelTotalTime"))
         {
            _loc1_ = GameFrame.battleModelManager.levelInfo.totalTime;
         }
         GameFrame.battleModelManager.levelInfo.setMaxTime(_loc1_);
         GameFrame.battleModelManager.levelInfo.addTime(_loc1_);
         lastSecondBossSkill = 0;
         if(this._objectVo.properties.hasOwnProperty("lastSecondBossSkill"))
         {
            lastSecondBossSkill = this._objectVo.properties.lastSecondBossSkill;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(GameFrame.battleModelManager.levelInfo.Config.isPk() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isQc() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isXzQc() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPvP() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPvP2() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isQc2() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPetPk() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPetBrawl() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPetTower() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.islh() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isUnionWar() && BattleMapBase.Ins.isKeyReady == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.time > 0)
         {
            GameFrame.battleModelManager.levelInfo.addTime(-1);
         }
         else
         {
            over();
         }
      }
      
      private function over() : void
      {
         if(_send)
         {
            return;
         }
         _send = true;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc5_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc4_:Vector.<GameObject> = undefined;
         _loc6_ = 0;
         var _loc2_:CharEntity = null;
         super.doInAdvance(param1);
         if(lastSecondBossSkill > 0)
         {
            if(!_boss)
            {
               _loc5_ = BattleModelManager.getIns().getCamp2();
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc6_].getComponent(CharEntity) as CharEntity;
                  if(_loc3_ && _loc3_.userVo && _loc3_.userVo.boss == 1)
                  {
                     _boss = _loc3_;
                  }
                  _loc6_++;
               }
            }
            if(_boss && GameFrame.battleModelManager.levelInfo.time <= 1)
            {
               _releaseTime += param1;
               if(!_releaseSkill)
               {
                  _boss.RelaseSkill(SkillModelManager.getIns().getSkillConfigVOByID(this.lastSecondBossSkill),_boss.GetPosition().clone(),_boss.GetDirection().clone());
                  _releaseSkill = true;
               }
               if(_releaseTime >= 0.5)
               {
                  _releaseTime = -1000;
                  _loc4_ = BattleModelManager.getIns().getCamp1();
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc2_ = _loc4_[_loc6_].getComponent(CharEntity) as CharEntity;
                     if(_loc2_)
                     {
                        _loc2_.userVo.updateHP(-_loc2_.userVo.allhpMax,false,"lastSecondBossSkill");
                     }
                     _loc6_++;
                  }
               }
            }
         }
      }
   }
}

