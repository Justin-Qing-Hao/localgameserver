package prefabs.scripts
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import models.vo.UserVO;
   import viewers.container.BattleMapBase;
   
   public class TriggerLev12_3Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      private var _isEnter:Boolean;
      
      private var _regainTime:Number;
      
      private var _char:CharEntity;
      
      public function TriggerLev12_3Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         GameFrame.juggler.delayCall(onEnter,0.03);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:TMXLayer = null;
         super.doInAdvance(param1);
         if(this._char)
         {
            if(this._char.CurrentState == this._objectVo.properties.bossSkill)
            {
               this._char = null;
               _loc2_ = BattleMapBase.Ins.map.GetLayerByName("提示");
               if(_loc2_)
               {
                  _loc2_.visible = true;
               }
               this.reInit();
            }
         }
      }
      
      private function reInit() : void
      {
         var _loc4_:String = null;
         var _loc5_:GameObject = null;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:Tween = null;
         var _loc1_:ChangeOnOffEntity = null;
         _loc3_ = null;
         this._isEnter = false;
         var _loc2_:Array = [];
         var _loc7_:Array = [];
         if(this._objectVo.properties.hasOwnProperty("fadeObjs"))
         {
            _loc6_ = this._objectVo.properties["fadeObjs"].split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc4_);
               if(_loc5_)
               {
                  _loc5_.rotation += 90;
                  _loc3_ = new Tween(_loc5_,0.2);
                  GameFrame.juggler.add(_loc3_);
                  _loc3_.fadeTo(1);
               }
               _loc8_++;
            }
            _loc6_ = this._objectVo.properties["completeObjectNames"].split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc4_);
               if(_loc5_)
               {
                  _loc7_.push(_loc5_.Position.clone());
                  _loc3_ = new Tween(_loc5_,0.2);
                  GameFrame.juggler.add(_loc3_);
                  _loc3_.fadeTo(1);
                  _loc1_ = _loc5_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
                  if(_loc1_)
                  {
                     _loc1_.InitState(1);
                  }
               }
               _loc8_++;
            }
            _loc6_.push(_loc6_.shift());
            this._objectVo.properties["completeObjectNames"] = _loc6_.join(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc4_);
               if(_loc5_)
               {
                  _loc5_.objectVo.properties["completeState"] = "idle" + (_loc8_ + 1);
               }
               _loc8_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("activeObjs"))
         {
            _loc6_ = this._objectVo.properties["activeObjs"].split(";");
            _loc6_.unshift(_loc6_.pop());
            this._objectVo.properties["activeObjs"] = _loc6_.join(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc4_);
               if(_loc5_)
               {
                  _loc5_.active = true;
               }
               _loc8_++;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         checkconditionObjectNames();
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
         if(this._regainTime > 0 && this._char)
         {
            this._regainTime -= 1;
            if(this._regainTime <= 0)
            {
               if(this._char)
               {
                  UserVO(this._char.userVo).currPowerNum = this._char.userVo.configVo.powerMax;
               }
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         _cb = param1;
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc6_:ChangeOnOffEntity = null;
         var _loc1_:Boolean = false;
         var _loc4_:int = 0;
         var _loc2_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc5_:Array = String(this._objectVo.properties["completeObjectNames"]).split(";");
         var _loc8_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(_loc2_[_loc7_]);
            _loc6_ = _loc3_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            if(!_loc6_)
            {
               break;
            }
            if(_loc6_.getComplete())
            {
               _loc8_.push(_loc2_[_loc7_]);
            }
            _loc7_++;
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
         var _loc8_:String = null;
         var _loc11_:GameObject = null;
         var _loc12_:Array = null;
         var _loc7_:int = 0;
         var _loc10_:String = null;
         var _loc4_:Array = null;
         var _loc14_:int = 0;
         var _loc9_:Tween = null;
         var _loc15_:Array = null;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         if(this._isEnter)
         {
            return;
         }
         var _loc6_:TMXLayer = BattleMapBase.Ins.map.GetLayerByName("提示");
         if(_loc6_)
         {
            _loc6_.visible = false;
         }
         this._isEnter = true;
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc12_ = this._objectVo.properties["triggerNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc12_.length)
            {
               _loc8_ = _loc12_[_loc7_];
               _loc11_ = GameObject.FindGameObjectByName(_loc8_);
               _loc11_.TriggerIn(this.gameObject);
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
         {
            _loc10_ = this._objectVo.properties.onDeleteDelotherNames;
            _loc4_ = _loc10_.split(";");
            _loc14_ = 0;
            while(_loc14_ < _loc4_.length)
            {
               _loc8_ = _loc4_[_loc14_];
               _loc11_ = GameObject.FindGameObjectByName(_loc8_);
               _loc11_.Destroy();
               _loc14_++;
            }
         }
         _loc11_ = null;
         var _loc1_:Array = [];
         if(this._objectVo.properties.hasOwnProperty("activeObjs"))
         {
            _loc12_ = this._objectVo.properties["activeObjs"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc12_.length)
            {
               _loc8_ = _loc12_[_loc7_];
               _loc11_ = GameObject.FindGameObjectByName(_loc8_);
               if(_loc11_)
               {
                  _loc11_.active = false;
               }
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("fadeObjs"))
         {
            _loc12_ = this._objectVo.properties["fadeObjs"].split(";");
            _loc12_ = _loc12_.concat(this._objectVo.properties["completeObjectNames"].split(";"));
            _loc7_ = 0;
            while(_loc7_ < _loc12_.length)
            {
               _loc8_ = _loc12_[_loc7_];
               _loc11_ = GameObject.FindGameObjectByName(_loc8_);
               if(_loc11_)
               {
                  _loc9_ = new Tween(_loc11_,1);
                  GameFrame.juggler.add(_loc9_);
                  _loc9_.fadeTo(0);
               }
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("bossRemoveBuffs"))
         {
            _loc15_ = this._objectVo.properties.bossRemoveBuffs.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc15_.length)
            {
               _loc13_ = int(_loc15_[_loc5_]);
               _loc3_ = int(this._objectVo.properties.bossId);
               _loc2_ = GameFrame.battleModelManager.getEntityByCharId(_loc3_);
               if(_loc2_)
               {
                  this._char = _loc2_.getComponent(CharEntity) as CharEntity;
                  if(this._char)
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(this._char,[_loc13_]);
                  }
               }
               _loc5_++;
            }
         }
         Debug.Log("onEnter",this);
         if(this._objectVo.properties.regainTime0 > 0)
         {
            this._regainTime = this._objectVo.properties.regainTime0;
            this._objectVo.properties.regainTime0 = 0;
         }
         else
         {
            this._regainTime = this._objectVo.properties.regainTime;
         }
         if(!_loc11_)
         {
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         _cb = null;
      }
   }
}

