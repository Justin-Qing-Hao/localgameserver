package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import nape.space.Space;
   
   public class BuffTriggerEntity extends TriggerEntity
   {
      
      private var _rangeBuffs:Array;
      
      private var _buffs:Array;
      
      private var whoTriggerTag:Array;
      
      private var onOff:Boolean;
      
      private var onOffParam:Object;
      
      private var _rigid:RigidBody;
      
      private var _stateTime:Array;
      
      private var stateTime:Array;
      
      private var currState:int;
      
      private var _space:Object;
      
      private var states:Array;
      
      private var _mids:Array;
      
      private var triggerUpdateEnabled:Array;
      
      private var checkNoBuff_to_add:Array;
      
      public function BuffTriggerEntity(param1:ObjectVO = null)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!this._objectVo)
         {
            this._objectVo = this.gameObject.objectVo;
         }
         super.Awake();
         _rangeBuffs = [];
         if(this.objectVo.properties.hasOwnProperty("rangeBuffIds"))
         {
            _rangeBuffs = String(this.objectVo.properties.rangeBuffIds).split(";");
         }
         _buffs = [];
         if(this.objectVo.properties.hasOwnProperty("buffIds"))
         {
            _buffs = String(this.objectVo.properties.buffIds).split(";");
         }
         this._mids = [];
         if(this.objectVo.properties.hasOwnProperty("mids"))
         {
            _mids = String(this.objectVo.properties.mids).split(";");
            _loc2_ = 0;
            while(_loc2_ < _mids.length)
            {
               _mids[_loc2_] = Number(_mids[_loc2_]);
               _loc2_++;
            }
         }
         whoTriggerTag = String(this.objectVo.properties.whoTriggerTag).split(";");
         if(this._objectVo.properties.hasOwnProperty("onOff"))
         {
            this.onOff = this._objectVo.properties.onOff;
         }
         this._rigid = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(this._objectVo.properties.hasOwnProperty("onOffParam"))
         {
            this.onOffParam = JSON.parse(this._objectVo.properties.onOffParam).param;
            this.stateTime = this.onOffParam.time.concat();
            this._stateTime = this.onOffParam.time.concat();
            this.states = this.onOffParam.states;
            this.currState = 0;
            this._space = this._rigid.body.space;
            doInAdvance(this.onOffParam.currStartTime);
         }
         this.onOffParam;
         if(this._objectVo.properties.hasOwnProperty("triggerUpdateEnabled"))
         {
            this.triggerUpdateEnabled = this._objectVo.properties.triggerUpdateEnabled.split(";");
            _loc1_ = 0;
            while(_loc1_ < this.triggerUpdateEnabled.length)
            {
               this.triggerUpdateEnabled[_loc1_] = this.triggerUpdateEnabled[_loc1_].split(",");
               this.triggerUpdateEnabled[_loc1_][1] = this.triggerUpdateEnabled[_loc1_][1] == "true" ? true : false;
               _loc1_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("checkNoBuff_to_add"))
         {
            this.checkNoBuff_to_add = this._objectVo.properties.checkNoBuff_to_add.split(";");
         }
      }
      
      override protected function onDeleteByShowStageClear() : void
      {
         super.onDeleteByShowStageClear();
         BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
      }
      
      override protected function onDeleteByShowStageWin() : void
      {
         super.onDeleteByShowStageWin();
         BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc10_:int = 0;
         var _loc6_:GameObject = null;
         var _loc4_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:Object = null;
         var _loc7_:GameObject = null;
         var _loc3_:CollectPowerEntity = null;
         super.doInAdvance(param1);
         if(this.onOff)
         {
            _loc5_ = param1;
            this._stateTime[this.currState] -= param1;
            while(this._stateTime[this.currState] < 0)
            {
               _loc2_ = Number(this._stateTime[this.currState]);
               this._stateTime[this.currState] = this.stateTime[this.currState];
               this.currState++;
               if(this.currState >= this._stateTime.length)
               {
                  this.currState = 0;
               }
               var _loc12_:int = this.currState;
               var _loc11_:Number = this._stateTime[_loc12_] + _loc2_;
               this._stateTime[_loc12_] = _loc11_;
            }
            if(this._rigid)
            {
               if(this.states[this.currState] == 0)
               {
                  this._rigid.body.space = null;
               }
               else if(this.states[this.currState] == 1)
               {
                  this._rigid.body.space = this._space as Space;
               }
            }
         }
         if(this.onOffParam)
         {
            _loc10_ = 0;
            while(_loc10_ < this._enters.length)
            {
               _loc6_ = this._enters[_loc10_];
               _loc4_ = this.onOffParam.trigger;
               if(_loc4_)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc4_.length)
                  {
                     _loc8_ = _loc4_[_loc9_];
                     if(_loc8_.hasOwnProperty("interval") == false)
                     {
                        _loc8_.interval = 999;
                     }
                     if(_loc8_.hasOwnProperty("cinterval") == false)
                     {
                        _loc8_.cinterval = _loc8_.interval;
                     }
                     _loc8_.cinterval -= param1;
                     if(_loc8_.cinterval <= 0)
                     {
                        _loc8_.cinterval = _loc8_.interval;
                        _loc7_ = GameObject.FindGameObjectByName(_loc8_.name);
                        if(_loc7_)
                        {
                           if(_loc8_.func == "CollectPowerEntity.addPower")
                           {
                              _loc3_ = _loc7_.getComponent(CollectPowerEntity) as CollectPowerEntity;
                              _loc3_.addPower(_loc6_,_loc8_.value);
                           }
                        }
                     }
                     _loc9_++;
                  }
               }
               _loc10_++;
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:CharEntity = null;
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tag == "skill")
            {
               return;
            }
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            if(ArrayUtils.arrayHasOne(whoTriggerTag,param1.otherGameObject.tags))
            {
               if(this._mids.length == 0)
               {
                  whoEnter(param1.otherGameObject);
               }
               else
               {
                  _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc2_ && _loc2_.manConfig && this._mids.indexOf(_loc2_.manConfig.id) > -1)
                  {
                     whoEnter(param1.otherGameObject);
                  }
               }
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:CharEntity = null;
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tag == "skill")
            {
               return;
            }
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            if(ArrayUtils.arrayHasOne(whoTriggerTag,param1.otherGameObject.tags))
            {
               if(this._mids.length == 0)
               {
                  whoExit(param1.otherGameObject);
               }
               else
               {
                  _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc2_ && _loc2_.manConfig && this._mids.indexOf(_loc2_.manConfig.id) > -1)
                  {
                     whoExit(param1.otherGameObject);
                  }
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc9_:int = 0;
         var _loc1_:GameObject = null;
         var _loc4_:Boolean = false;
         var _loc8_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc6_:Vector.<BuffVO> = undefined;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         super.doIn1Second();
         if(this.checkNoBuff_to_add)
         {
            _loc9_ = 0;
            while(_loc9_ < this._enters.length)
            {
               _loc1_ = this._enters[_loc9_];
               if(_loc1_ && !_loc1_.deleted)
               {
                  if(_loc1_.data && _loc1_.data.triggerUpdateEnabled)
                  {
                     _loc8_ = 0;
                     while(_loc8_ < _loc1_.data.triggerUpdateEnabled.length)
                     {
                        if(_loc1_.data.triggerUpdateEnabled[_loc8_][0] == this.objectVo.name && _loc1_.data.triggerUpdateEnabled[_loc8_][1] == false)
                        {
                           _loc4_ = true;
                           break;
                        }
                        _loc8_++;
                     }
                  }
                  if(_loc4_)
                  {
                     break;
                  }
                  _loc3_ = _loc1_.getComponent(CharEntity) as CharEntity;
                  if(_loc3_)
                  {
                     _loc6_ = BuffManager.getIns().getBuffsBySender(this.gameObject);
                     _loc2_ = 0;
                     _loc7_ = 0;
                     while(_loc7_ < _loc6_.length)
                     {
                        if(checkNoBuff_to_add.indexOf(_loc6_[_loc7_].config.id) == -1)
                        {
                           _loc2_++;
                        }
                        _loc7_++;
                     }
                     if(_loc2_ == checkNoBuff_to_add.length)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < checkNoBuff_to_add.length)
                        {
                           BuffManager.getIns().createBuffs(checkNoBuff_to_add[_loc5_],this.gameObject,_loc3_);
                           _loc5_++;
                        }
                     }
                  }
               }
               _loc9_++;
            }
         }
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         super.OnSensorOnGoing(param1);
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         var _loc4_:CharEntity = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         _loc8_ = 0;
         var _loc2_:String = null;
         var _loc5_:GameObject = null;
         super.whoEnter(param1);
         _loc8_ = 0;
         while(_loc8_ < _rangeBuffs.length)
         {
            _loc4_ = param1.getComponent(CharEntity) as CharEntity;
            if(_loc4_)
            {
               BuffManager.getIns().createBuffs(_rangeBuffs[_loc8_],this.gameObject,_loc4_);
            }
            _loc8_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _buffs.length)
         {
            _loc4_ = param1.getComponent(CharEntity) as CharEntity;
            if(_loc4_)
            {
               BuffManager.getIns().createBuffs(_buffs[_loc7_],this.gameObject,_loc4_);
            }
            _loc7_++;
         }
         if(this.onOffParam || this.checkNoBuff_to_add)
         {
            if(this._enters.indexOf(param1) < 0)
            {
               this._enters.push(param1);
            }
         }
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
         {
            _loc3_ = this._objectVo.properties.onDeleteDelotherNames;
            _loc6_ = _loc3_.split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc2_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc5_)
               {
                  _loc5_.Destroy();
               }
               else
               {
                  SimpleTextLog.getIns().log2("onDeleteDelotherNames找不到=" + _loc2_);
               }
               _loc8_++;
            }
         }
         param1.data.triggerUpdateEnabled = this.triggerUpdateEnabled;
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         var _loc3_:CharEntity = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         super.whoExit(param1);
         _loc4_ = 0;
         while(_loc4_ < _rangeBuffs.length)
         {
            _loc3_ = param1.getComponent(CharEntity) as CharEntity;
            if(_loc3_)
            {
               BuffManager.getIns().removeEntityBuffBySendAndId(this.gameObject,_loc3_,_rangeBuffs[_loc4_]);
            }
            _loc4_++;
         }
         if(this.onOffParam || this.checkNoBuff_to_add)
         {
            _loc2_ = this._enters.indexOf(param1);
            if(_loc2_ > -1)
            {
               this._enters.splice(_loc2_,1);
            }
         }
         delete param1.data.triggerUpdateEnabled;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.objectVo && this.objectVo.properties.removeExit)
         {
            BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = true;
         }
      }
      
      public function reSetRangeBuffIds(param1:Array) : void
      {
         _rangeBuffs = param1;
      }
   }
}

