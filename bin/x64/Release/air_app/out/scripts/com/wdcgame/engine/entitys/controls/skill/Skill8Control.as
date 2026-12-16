package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill8Control extends SkillControl
   {
      
      private var _parentGameObject:GameObject;
      
      private var _parentRigidboy:RigidBody;
      
      public function Skill8Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         this._parentGameObject = this._parent.gameObject;
         this._parentRigidboy = this._parent.gameObject.getComponent(RigidBody) as RigidBody;
         if(_parentGameObject)
         {
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity);
         }
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
      }
      
      override public function Destroy() : void
      {
         var _loc1_:CharEntity = null;
         if(_parentGameObject)
         {
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity.multiply(-1));
            _loc1_ = _parentGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc1_)
            {
               if(this.skill.shootStopAssetLink)
               {
                  if(this.skill.followParent)
                  {
                     if(this._parent.CurrentState == _parentState)
                     {
                        _loc1_.OnSkillControlDestroy(this.skill.shootStopAssetLink);
                     }
                  }
               }
            }
         }
         super.Destroy();
      }
   }
}

