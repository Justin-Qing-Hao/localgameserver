package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class TriggerGala_05Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      private var _isEnter:Boolean;
      
      private var reBackTime:Object = {};
      
      private var regainTime:Number = 0;
      
      public function TriggerGala_05Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(regainTime > 0)
         {
            regainTime -= param1;
            if(regainTime <= 0)
            {
               this.reInit();
            }
         }
      }
      
      private function reInit() : void
      {
         var _loc2_:String = null;
         var _loc4_:GameObject = null;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:ChangeOnOffEntity = null;
         this._isEnter = false;
         var _loc1_:Array = [];
         var _loc7_:Array = [];
         if(this._objectVo.properties.hasOwnProperty("activeObjs"))
         {
            _loc5_ = this._objectVo.properties["activeObjs"].split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc2_ = _loc5_[_loc8_];
               _loc4_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc4_)
               {
                  _loc4_.active = true;
               }
               _loc8_++;
            }
         }
         var _loc3_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc4_ = GameObject.FindGameObjectByName(_loc3_[_loc8_]);
            _loc6_ = _loc4_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            _loc4_.TriggerIn(this);
            _loc8_++;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         checkconditionObjectNames();
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         _cb = param1;
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc3_:GameObject = null;
         var _loc7_:ChangeOnOffEntity = null;
         var _loc6_:int = 0;
         var _loc1_:Boolean = false;
         var _loc4_:int = 0;
         var _loc2_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc5_:Array = String(this._objectVo.properties["completeObjectNames"]).split(";");
         var _loc8_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(_loc2_[_loc6_]);
            _loc7_ = _loc3_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            if(!_loc7_)
            {
               break;
            }
            if(_loc7_.getComplete())
            {
               _loc8_.push(_loc2_[_loc6_]);
            }
            _loc6_++;
         }
         if(_loc8_.length == _loc5_.length)
         {
            _loc1_ = true;
            _loc4_ = 0;
            while(_loc4_ < _loc8_.length)
            {
               if(_loc5_.indexOf(_loc8_[_loc4_]) == -1)
               {
                  _loc1_ = false;
                  return;
               }
               _loc4_++;
            }
            onEnter();
            return;
         }
      }
      
      private function onEnter() : void
      {
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:BattleAttackItemEntity = null;
         if(this._isEnter)
         {
            return;
         }
         this._isEnter = true;
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc4_ = this._objectVo.properties["triggerNames"].split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               _loc2_ = _loc3_.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
               if(_loc2_)
               {
                  _loc2_.DelayToAttack(_loc3_.objectVo.properties["skillCd"]);
               }
               else
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
               _loc5_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("activeObjs"))
         {
            _loc4_ = this._objectVo.properties["activeObjs"].split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc3_)
               {
                  _loc3_.active = false;
               }
               _loc5_++;
            }
         }
         this.regainTime = this._objectVo.properties.regainTime;
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         _cb = null;
      }
   }
}

