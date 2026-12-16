package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import nape.dynamics.InteractionFilter;
   import nape.geom.AABB;
   import nape.phys.BodyList;
   
   public class OnOffGroundEntity2 extends ComponentBase
   {
      
      private var _ani:Animator;
      
      private var objectVo:ObjectVO;
      
      private var _currentState:String;
      
      private var _stateArr:Array;
      
      private var _aniLoopMode:Array;
      
      private var body:RigidBody;
      
      private var _offing:Boolean;
      
      private var _isStand:Boolean;
      
      private var _whoTriggerTag:Array;
      
      private var _dropGas:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _delayArr:Array;
      
      public function OnOffGroundEntity2(param1:ObjectVO)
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
         _ani = this.gameObject.getComponent(Animator) as Animator;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(objectVo.properties["states"] == undefined)
         {
            throw new NullError(this.objectVo.name + "-stateArr=null");
         }
         _stateArr = String(objectVo.properties["states"]).split(";");
         _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
         if(objectVo.properties["delay"])
         {
            this._delayArr = objectVo.properties["delay"].split(";");
         }
         if(this.objectVo.properties.hasOwnProperty("whoTriggerTag"))
         {
            _whoTriggerTag = this.objectVo.properties.whoTriggerTag.split(";");
         }
         this.appear();
      }
      
      public function appear() : void
      {
         if(this.deleted || this.isDie || !this.body || !this.body.body)
         {
            return;
         }
         play(0);
         this.gameObject.active = true;
         this.body.active = true;
      }
      
      public function idle() : void
      {
         play(1);
      }
      
      public function dead() : void
      {
         play(2);
         var _loc1_:int = 0;
         if(this._delayArr && Number(this._delayArr[2]) > 0)
         {
            _loc1_ = Number(this._delayArr[2]);
         }
         GameFrame.juggler.delayCall(this.ondeadDelay,_loc1_);
      }
      
      private function ondeadDelay() : void
      {
         this.body.active = false;
      }
      
      private function play(param1:int) : void
      {
         var _loc2_:String = _stateArr[param1];
         var _loc3_:int = int(_aniLoopMode[param1]);
         setCurrentState(_loc2_,_loc3_);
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
         if(this.objectVo.properties.hasOwnProperty("destroyBySkillBullet"))
         {
            _loc3_ = param1.getComponent(SkillControl) as SkillControl;
            if(_loc3_)
            {
               _loc2_ = _loc3_.skill;
               if(_loc2_.bullet && _loc2_.bullet2)
               {
               }
            }
         }
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         super.OnCollisionExit(param1);
         if(_whoTriggerTag && _whoTriggerTag.length > 0)
         {
            _loc2_ = false;
            _loc3_ = 0;
            while(_loc3_ < _whoTriggerTag.length)
            {
               if(param1.otherGameObject.tags.indexOf(_whoTriggerTag[_loc3_]) > -1)
               {
                  _loc2_ = true;
                  break;
               }
               _loc3_++;
            }
            if(!_loc2_)
            {
               return;
            }
         }
         if(param1.body == this.body)
         {
            _isStand = false;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:Vector2D = null;
         super.doIn1Second();
         var _loc3_:InteractionFilter = new InteractionFilter(256,2);
         var _loc4_:AABB = this.body.body.bounds.copy();
         var _loc5_:BodyList = Nape.Ins.space.bodiesInAABB(_loc4_,true,true,_loc3_);
         if(_loc5_.length > 0)
         {
            _loc6_ = 0;
            for(; _loc6_ < _loc5_.length; _loc6_++)
            {
               if(this.active)
               {
                  try
                  {
                     _loc2_ = _loc5_.at(_loc6_).userData.data.gameObject;
                     if(_loc2_.tag.indexOf("player") > -1 || _loc2_.tag.indexOf("pet") > -1 || _loc2_.tag.indexOf("horse") > -1)
                     {
                        _loc1_ = _loc2_.Position.clone();
                        _loc1_.y += 60;
                        _loc2_.setPosition(_loc1_);
                     }
                  }
                  catch(error:Error)
                  {
                     continue;
                  }
               }
            }
         }
      }
   }
}

