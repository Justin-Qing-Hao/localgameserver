package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E233501 extends MonsterEntity
   {
      
      private var _checkMid:int;
      
      private var _cd:Number;
      
      private var checkCd:Number;
      
      private var _checkNum1:int;
      
      private var _checkNum2:int;
      
      private var _checkNum2ByLessHp:Number;
      
      private var lastState:String;
      
      private var _needToAttack1:Boolean;
      
      private var _midDeadLostHp:Number;
      
      private var _checkMonsters:Array = [];
      
      private var _addBuffMonsters:Array = [];
      
      private var _hasMidAddBuffs:Array;
      
      public function E233501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _checkMid = 233601;
         if(this.manConfig.custom)
         {
            _checkMid = this.manConfig.custom.checkMid || _checkMid;
         }
         _cd = 2;
         if(this.manConfig.custom)
         {
            checkCd = this.manConfig.custom.checkCd || _cd;
         }
         _cd = checkCd;
         _checkNum1 = 1;
         if(this.manConfig.custom)
         {
            _checkNum1 = this.manConfig.custom.checkNum || _checkNum1;
         }
         _checkNum2 = 2;
         if(this.manConfig.custom)
         {
            _checkNum2 = this.manConfig.custom.checkNum2 || _checkNum2;
         }
         _checkNum2ByLessHp = 0.5;
         if(this.manConfig.custom)
         {
            _checkNum2ByLessHp = this.manConfig.custom.checkNum2ByLessHp || _checkNum2ByLessHp;
         }
         _midDeadLostHp = -0.5;
         if(this.manConfig.custom)
         {
            _midDeadLostHp = this.manConfig.custom.midDeadLostHp || _midDeadLostHp;
         }
         _hasMidAddBuffs = [];
         if(this.manConfig.custom)
         {
            _hasMidAddBuffs = this.manConfig.custom.hasMidAddBuffs || _hasMidAddBuffs;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:CharEntity = null;
         var _loc6_:CharEntity = null;
         var _loc11_:int = 0;
         var _loc5_:Vector.<GameObject> = undefined;
         var _loc10_:int = 0;
         var _loc2_:GameObject = null;
         var _loc9_:ManEntity = null;
         var _loc3_:Array = null;
         super.doInAdvance(param1);
         if(lastState == "attack1" && this.CurrentState != "attack1")
         {
            lastState = null;
            this.CanAI = true;
            this.StartCurrentAI();
         }
         if(lastState == "attack2" && this.CurrentState != "attack2")
         {
            lastState = null;
            this.CanAI = true;
            this.StartCurrentAI();
         }
         var _loc4_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < _checkMonsters.length)
         {
            if(!(!_checkMonsters[_loc12_] || _checkMonsters[_loc12_].isDie))
            {
               _loc4_++;
            }
            _loc12_++;
         }
         _cd -= param1;
         if(_cd <= 0)
         {
            _cd = checkCd;
            _loc7_ = _checkNum1;
            if(this.userVo.hp / this.userVo.allhpMax < this._checkNum2ByLessHp)
            {
               _loc7_ = _checkNum2;
            }
            if(_loc4_ < _loc7_)
            {
               _needToAttack1 = true;
            }
         }
         if(_needToAttack1)
         {
            gotoSummon();
         }
         _loc12_ = 0;
         while(_loc12_ < _checkMonsters.length)
         {
            _loc8_ = _checkMonsters[_loc12_];
            if(_loc8_ && _loc8_.isDie)
            {
               gotoAttack2();
               _checkMonsters.splice(_loc12_,1);
               this.userVo.updateHP(Math.round(this.userVo.allhpMax * _midDeadLostHp),false,"");
               break;
            }
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _addBuffMonsters.length)
         {
            _loc6_ = _addBuffMonsters[_loc12_];
            if(_loc8_ && _loc8_.isDie)
            {
               _addBuffMonsters.splice(_loc12_,1);
               break;
            }
            _loc12_++;
         }
         _loc4_ = 0;
         _loc11_ = 0;
         while(_loc11_ < _addBuffMonsters.length)
         {
            if(!(!_addBuffMonsters[_loc11_] || _addBuffMonsters[_loc11_].isDie))
            {
               _loc4_++;
            }
            _loc11_++;
         }
         if(_loc4_ == 0)
         {
            _loc5_ = BattleModelManager.getIns().getManNoMeCamp(this.userVo.campId,false);
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               _loc2_ = _loc5_[_loc10_];
               _loc9_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(_loc9_)
               {
                  _loc3_ = this._hasMidAddBuffs[1];
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc9_,_loc3_);
               }
               _loc10_++;
            }
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc9_:ManEntity = null;
         var _loc6_:int = 0;
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc2_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         super.OnSummon(param1);
         if(param1)
         {
            _loc9_ = param1.getComponent(ManEntity) as ManEntity;
            if(_loc9_)
            {
               if(_loc9_.userVo.configVo.id == this._checkMid)
               {
                  _checkMonsters.push(_loc9_);
               }
               _loc6_ = int(this._hasMidAddBuffs[0]);
               if(_loc9_.userVo.configVo.id == _loc6_)
               {
                  _addBuffMonsters.push(_loc9_);
               }
               _loc4_ = BattleModelManager.getIns().getManNoMeCamp(this.userVo.campId,false);
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc7_];
                  if(_loc2_)
                  {
                     _loc5_ = _loc2_.getComponent(ManEntity) as ManEntity;
                     if(_loc5_)
                     {
                        if(_loc9_.userVo.configVo.id == _loc6_)
                        {
                           _loc3_ = this._hasMidAddBuffs[1];
                           _loc8_ = 0;
                           while(_loc8_ < _loc3_.length)
                           {
                              BuffManager.getIns().createBuffs(_loc3_[_loc8_],this,_loc5_);
                              _loc8_++;
                           }
                        }
                     }
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      private function gotoSummon() : void
      {
         if(this.isInAttacking)
         {
            return;
         }
         this.CanAI = false;
         clearStiffTimer();
         this.PauseCurrentAI();
         this.ClearCurrentAI();
         this.ToIdle();
         ToAttack("attack1");
         this.lastState = "attack1";
         _needToAttack1 = false;
      }
      
      private function gotoAttack2() : void
      {
         if(this.CurrentState == "attack2")
         {
            return;
         }
         this.CanAI = false;
         clearStiffTimer();
         this.PauseCurrentAI();
         this.ClearCurrentAI();
         this.ToIdle();
         ToAttack("attack2");
         this.lastState = "attack2";
      }
   }
}

