package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Stay16_3aEntity extends ComponentBase
   {
      
      protected var _objectVo:ObjectVO;
      
      protected var body:IComponent;
      
      protected var _enters:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var deleteByStageClear:Boolean;
      
      private var whoTriggerTags:Array;
      
      private var enterVisible:Array;
      
      private var exitInVisible:Array;
      
      private var _isEntering:Boolean;
      
      private var _enterTime:Number = 0;
      
      private var stayTime:Number;
      
      private var deleteAfterTrigger:Boolean;
      
      private var ani:Animator;
      
      private var cd:Number;
      
      public function Stay16_3aEntity(param1:ObjectVO)
      {
         this._objectVo = param1;
         super();
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         deleteByStageClear = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByStageClear"))
         {
            deleteByStageClear = true;
         }
         stayTime = this._objectVo.properties.stayTime;
         this.whoTriggerTags = String(this._objectVo.properties.whoTriggerTag).split(";");
         this.deleteAfterTrigger = false;
         if(this.objectVo.properties.hasOwnProperty("deleteAfterTrigger"))
         {
            this.deleteAfterTrigger = this.objectVo.properties.deleteAfterTrigger;
         }
         this.ani = this.gameObject.getComponent(Animator) as Animator;
         this.cd = NaN;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:GameObject = null;
         super.TriggerIn(param1);
         var _loc3_:Array = this.objectVo.properties.stayTriggerNames.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_].split("-");
            _loc4_ = GameObject.FindGameObjectByName(_loc2_[0]);
            _loc4_.active = true;
            _loc5_++;
         }
         this.cd = this.objectVo.properties.cd;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.deleteByStageClear)
         {
            if(GameFrame.battleModelManager.getBossDead())
            {
               gameObject.FlagDelete();
            }
         }
         if(this.cd > 0)
         {
            if(_isEntering)
            {
               _enterTime += param1;
               if(_enterTime >= stayTime)
               {
                  this.toTrigger();
               }
            }
            else
            {
               _enterTime = 0;
            }
            if(isNaN(this.cd) == false)
            {
               this.cd -= param1;
               if(this.cd <= 0)
               {
                  this.toTriggerAttack();
               }
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc2_:GameObject = null;
         super.OnSensorEnter(param1);
         if(this._objectVo.properties.hasOwnProperty("hasCondition") && this._objectVo.properties["hasCondition"])
         {
            return;
         }
         if(param1.body == this.body)
         {
            _loc6_ = 0;
            _loc3_ = false;
            _loc5_ = 0;
            while(_loc5_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc5_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc5_++;
            }
            if(_loc3_)
            {
               whoEnter(param1.otherGameObject);
               _enters.push(param1.otherGameObject);
               if(this.objectVo.properties.hasOwnProperty("allIn"))
               {
                  if(this.objectVo.properties["allIn"])
                  {
                     _loc4_ = GameFrame.battleModelManager.levelInfo.users;
                     _loc6_ = 0;
                     while(_loc6_ < _loc4_.length)
                     {
                        if(!(!_loc4_[_loc6_] || _loc4_[_loc6_].isNotJoinBattle))
                        {
                           _loc2_ = GameFrame.battleModelManager.getEntityByUservoId(_loc4_[_loc6_].Id);
                           if(_loc2_ && _enters.indexOf(_loc2_) < 0)
                           {
                              return;
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
               onEnter();
            }
         }
      }
      
      private function toTrigger() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:GameObject = null;
         var _loc2_:Array = this.objectVo.properties.stayTriggerNames.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_].split("-");
            _loc3_ = GameObject.FindGameObjectByName(_loc1_[0]);
            _loc3_.visible = false;
            this.cd = NaN;
            _loc4_++;
         }
      }
      
      private function toTriggerAttack() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:GameObject = null;
         var _loc1_:CharEntity = null;
         var _loc3_:Array = this.objectVo.properties.stayTriggerNames.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_].split("-");
            _loc4_ = GameObject.FindGameObjectByName(_loc2_[0]);
            _loc1_ = _loc4_.getComponent(CharEntity) as CharEntity;
            _loc1_.SetCurrentState(_loc2_[1]);
            _loc4_.TriggerIn(this.gameObject);
            _loc4_.visible = false;
            _loc5_++;
         }
         this.cd = NaN;
      }
      
      protected function whoEnter(param1:GameObject) : void
      {
      }
      
      protected function whoExit(param1:GameObject) : void
      {
      }
      
      protected function inTriggerTargetName(param1:String) : void
      {
      }
      
      protected function outTriggerTargetName(param1:String) : void
      {
      }
      
      protected function onEnter() : void
      {
         var _loc2_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
         {
            _loc2_ = this._objectVo.properties.onDeleteDelotherNames;
            _loc4_ = _loc2_.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               _loc3_.Destroy();
               _loc5_++;
            }
         }
         _isEntering = true;
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:String = null;
         var _loc5_:GameObject = null;
         super.OnSensorExit(param1);
         if(this._objectVo.properties.hasOwnProperty("hasCondition") && this._objectVo.properties["hasCondition"])
         {
            return;
         }
         if(param1.body == this.body)
         {
            _loc3_ = false;
            _loc7_ = 0;
            while(_loc7_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc7_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc7_++;
            }
            if(_loc3_)
            {
               _loc4_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc4_,1);
               whoExit(param1.otherGameObject);
               if(this._objectVo.properties.hasOwnProperty("noManExit"))
               {
                  if(this._objectVo.properties["noManExit"] == true && _enters.length > 0)
                  {
                     return;
                  }
               }
               _isEntering = false;
               if(this._objectVo.properties.hasOwnProperty("triggerNames"))
               {
                  _loc6_ = this._objectVo.properties["triggerNames"].split(";");
                  _loc8_ = 0;
                  while(_loc8_ < _loc6_.length)
                  {
                     _loc2_ = _loc6_[_loc8_];
                     _loc5_ = GameObject.FindGameObjectByName(_loc2_);
                     if(_loc5_)
                     {
                        _loc5_.TriggerOut(this.gameObject);
                     }
                     outTriggerTargetName(_loc2_);
                     _loc8_++;
                  }
               }
            }
         }
      }
      
      private function visibleObject(param1:Boolean) : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         _loc4_ = 0;
         _loc3_ = null;
         if(param1)
         {
            _loc4_ = 0;
            while(_loc4_ < enterVisible.length)
            {
               _loc2_ = enterVisible[_loc4_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.active = true;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < enterVisible.length)
            {
               _loc2_ = exitInVisible[_loc4_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.active = false;
               }
               _loc4_++;
            }
         }
      }
   }
}

