package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class OnOffGroundEntity3 extends ComponentBase
   {
      
      private var _ani:DragonBoneAnimator;
      
      private var objectVo:ObjectVO;
      
      private var _currentState:String;
      
      private var _stateArr:Array;
      
      private var _aniLoopMode:Array;
      
      private var body:RigidBody;
      
      private var _standOffDelay:Number;
      
      private var _offing:Boolean;
      
      private var _isStand:Boolean;
      
      private var _whoTriggerTag:Array;
      
      private var _autoStand:Boolean;
      
      private var _delayTime:Number;
      
      private var drop_active:Boolean;
      
      private var oldmask:int = 0;
      
      public function OnOffGroundEntity3(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      public function getComplete() : Boolean
      {
         return _currentState == objectVo.properties.completeState;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _ani = this.gameObject.getComponent(Animator) as DragonBoneAnimator;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(objectVo.properties["states"] == undefined)
         {
            throw new NullError(this.objectVo.name + "-stateArr=null");
         }
         _stateArr = String(objectVo.properties["states"]).split(";");
         _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
         play("appear");
         if(this.objectVo.properties.hasOwnProperty("whoTriggerTag"))
         {
            _whoTriggerTag = this.objectVo.properties.whoTriggerTag.split(";");
         }
         _autoStand = false;
         if(this.objectVo.properties.hasOwnProperty("autoStand"))
         {
            _autoStand = this.objectVo.properties.autoStand;
         }
         this._delayTime = -1;
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this._delayTime = this.objectVo.properties.delayTime;
         }
         this.drop_active = false;
         if(this.objectVo.properties.hasOwnProperty("drop_active"))
         {
            this.drop_active = this.objectVo.properties.drop_active;
         }
      }
      
      private function play(param1:String) : void
      {
         var _loc2_:int = _stateArr.indexOf(param1);
         var _loc3_:int = int(_aniLoopMode[_loc2_]);
         setCurrentState(param1,_loc3_);
      }
      
      private function setCurrentState(param1:String, param2:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         _currentState = param1;
         _ani.GodAndPlay(param1,param2);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function OnBullet(param1:GameObject) : void
      {
         var _loc3_:SkillControl = null;
         var _loc2_:SkillParam = null;
         var _loc4_:Boolean = false;
         if(this.objectVo.properties.hasOwnProperty("destroyBySkillBullet"))
         {
            _loc3_ = param1.getComponent(SkillControl) as SkillControl;
            if(_loc3_)
            {
               _loc2_ = _loc3_.skill;
               if(_loc2_.bullet && _loc2_.bullet2)
               {
                  _loc4_ = true;
                  if(this.objectVo.properties.hasOwnProperty("drop_shootAssetLink"))
                  {
                     if(this.objectVo.properties.drop_shootAssetLink == _loc2_.shootAssetLink)
                     {
                        this.off();
                        return;
                     }
                  }
                  if(this.objectVo.properties.hasOwnProperty("open_shootAssetLink"))
                  {
                     if(this.objectVo.properties.open_shootAssetLink == _loc2_.shootAssetLink)
                     {
                        this.on();
                     }
                  }
               }
            }
         }
      }
      
      private function on() : void
      {
         if(this._currentState == "appear" || this._currentState == "idle")
         {
            return;
         }
         this.appear();
      }
      
      private function off() : void
      {
         var _loc1_:Boolean = false;
         if(this._currentState == "appear" || this._currentState == "dead")
         {
            return;
         }
         this.gameObject.active = this.drop_active;
         _offing = true;
         play("dead");
         if(this.oldmask == 0)
         {
            this.oldmask = this.body.collisionMask;
         }
         this.body.collisionMask = 0;
         if(this.objectVo.properties.hasOwnProperty("drop_active_body"))
         {
            _loc1_ = Boolean(this.objectVo.properties.drop_active_body);
            this.body.active = _loc1_;
         }
      }
      
      private function appear() : void
      {
         if(this.deleted || this.isDie || !this.body || !this.body.body)
         {
            return;
         }
         play("appear");
         this.gameObject.active = true;
         this.body.collisionMask = this.oldmask;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._ani && this._currentState == "appear" && this._ani.isComplete)
         {
            this.idle();
         }
      }
      
      private function idle() : void
      {
         play("idle");
         _offing = false;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = !this.gameObject.active;
         }
      }
   }
}

