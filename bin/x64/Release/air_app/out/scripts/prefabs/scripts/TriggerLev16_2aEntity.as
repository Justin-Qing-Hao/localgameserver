package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import models.vo.UserVO;
   
   public class TriggerLev16_2aEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      private var _isEnter:Boolean;
      
      private var _regainTime:Number;
      
      private var _char:CharEntity;
      
      private var _lastTime:Number = -1;
      
      private var hpPer:Number;
      
      private var fires:Array;
      
      private var _currFires:Object;
      
      private var _fireAttack1Time:Number;
      
      private var _fireTotal:uint;
      
      public function TriggerLev16_2aEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         hpPer = 0.05;
         if(this._objectVo.properties.hasOwnProperty("hpPer"))
         {
            hpPer = this._objectVo.properties.hpPer;
         }
         fires = this._objectVo.properties.fires.split(";");
         this._fireTotal = fires.length;
         _currFires = {};
         this._fireAttack1Time = Number(this._objectVo.properties.fireAttack1Time);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:UserVO = null;
         var _loc7_:int = 0;
         var _loc5_:GameObject = null;
         var _loc3_:Number = NaN;
         var _loc4_:CharEntity = null;
         _loc5_ = null;
         _loc4_ = null;
         super.doInAdvance(param1);
         if(this._char)
         {
            _loc6_ = this._char.userVo as UserVO;
            if(_loc6_)
            {
               if(Math.abs(_loc6_.totalHurtDamage) >= _loc6_.allhpMax * hpPer)
               {
                  _loc6_.totalHurtDamage += _loc6_.allhpMax * hpPer;
                  fire();
               }
            }
            _loc7_ = 0;
            for(var _loc2_:String in _currFires)
            {
               _loc5_ = _currFires[_loc2_][0];
               _loc3_ = Number(_currFires[_loc2_][1]);
               if(_loc3_ < this._fireAttack1Time)
               {
                  _loc3_ += param1;
                  _loc3_ = Math.round(_loc3_ * 10000) / 10000;
                  _currFires[_loc2_][1] = _loc3_;
                  _loc7_++;
               }
               else
               {
                  this.fires.push(_loc5_.name);
                  _loc4_ = _loc5_.getComponent(CharEntity) as CharEntity;
                  _loc4_.ToIdle();
                  _loc4_.GoToPlay("idle",1);
                  delete this._currFires[_loc2_];
               }
            }
            if(_loc7_ >= this._fireTotal)
            {
               for(_loc2_ in _currFires)
               {
                  _loc5_ = _currFires[_loc2_][0];
                  _loc4_ = _loc5_.getComponent(CharEntity) as CharEntity;
                  if(_loc4_)
                  {
                     _loc4_.ToIdle();
                  }
                  delete this._currFires[_loc2_];
               }
               fireSkill1();
            }
         }
      }
      
      private function fireSkill1() : void
      {
         var _loc3_:GameObject = null;
         var _loc1_:String = null;
         var _loc2_:BattleAttackItemEntity = null;
         SimpleTextLog.getIns().log2("fireSkill1");
         fires = this._objectVo.properties.fires.split(";");
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < fires.length)
         {
            _loc1_ = fires[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
               _loc2_.ToAttack("skill1");
            }
            _loc4_++;
         }
      }
      
      private function fire() : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:BattleAttackItemEntity = null;
         var _loc4_:int = 0;
         var _loc1_:String = fires[0];
         _loc3_ = GameObject.FindGameObjectByName(_loc1_);
         if(_loc3_)
         {
            _loc2_ = _loc3_.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
            if(_loc2_)
            {
               if(!_loc2_.CurrentState || _loc2_.CurrentState == "idle")
               {
                  fires.shift();
                  SimpleTextLog.getIns().log2("fire",_loc2_.CurrentState);
                  _loc2_.GoToPlay("attack1",1);
                  _currFires[_loc1_] = [_loc3_,0];
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         var _loc2_:int = int(this._objectVo.properties.bossId);
         var _loc1_:GameObject = GameFrame.battleModelManager.getEntityByCharId(_loc2_);
         if(_loc1_)
         {
            this._char = _loc1_.getComponent(CharEntity) as CharEntity;
         }
         else
         {
            this._char = null;
         }
      }
   }
}

