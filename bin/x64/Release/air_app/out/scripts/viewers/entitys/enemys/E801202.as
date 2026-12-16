package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.phys.HBRigidBody;
   import prefabs.scripts.MonsterEntity;
   
   public class E801202 extends MonsterEntity
   {
      
      private var _time:int = 0;
      
      private var _state:int;
      
      private var _collisionGroup:int;
      
      private var _collisionMask:int;
      
      public function E801202(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.userVo.SetHp(0);
         this._state = 2;
         this._time = 10;
         var _loc1_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(_loc1_)
         {
            this._collisionGroup = _loc1_.sensorGroup;
            this._collisionMask = _loc1_.collisionMask;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:HBRigidBody = null;
         super.doIn1Second();
         _time += 1;
         if(_time >= 10 && _state == 1)
         {
            this._state = 2;
            if(this.isDie == false)
            {
               this.ToAttack("skill1");
            }
         }
         if(_time >= 30 && this._state == 2)
         {
            this._state++;
            this.userVo.SetHp(this.userVo.hpMax);
            this.userVo.isDie = false;
            this.isDie = false;
            this.ToIdle();
            _loc1_ = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
            if(_loc1_)
            {
               _loc1_.sensorGroup = this._collisionGroup;
               _loc1_.sensorMask = this._collisionMask;
            }
            this._time = 0;
            this._state = 1;
         }
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this._currentState == "skill1")
         {
            this.userVo.SetHp(0);
         }
      }
      
      override public function GoToDie() : void
      {
         isDie = true;
         this.SetCurrentState("dead1");
         this.body.sensorGroup = 0;
         this.body.sensorMask = 0;
         var _loc1_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(_loc1_)
         {
            _loc1_.sensorGroup = _loc1_.sensorMask = 0;
         }
      }
   }
}

