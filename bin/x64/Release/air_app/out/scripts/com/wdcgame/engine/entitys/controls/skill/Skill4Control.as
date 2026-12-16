package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill4Control extends SkillControl
   {
      
      private var _parentGameObject:GameObject;
      
      private var _parentRigidboy:RigidBody;
      
      public function Skill4Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc1_:CharEntity = null;
         this._parentGameObject = this._parent.gameObject;
         this._parentRigidboy = this._parent.gameObject.getComponent(RigidBody) as RigidBody;
         if(_parentGameObject)
         {
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity);
            _loc1_ = _parentGameObject.getComponent(CharEntity) as CharEntity;
            _loc1_.GoToPlay(this.skill.shootAssetLink,1);
         }
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(!_parentGameObject)
         {
         }
         super.doInAdvance(param1);
      }
      
      override public function Destroy() : void
      {
         var _loc1_:CharEntity = null;
         if(_parentGameObject)
         {
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity.multiply(-1));
            _loc1_ = _parentGameObject.getComponent(CharEntity) as CharEntity;
            _loc1_.GoToPlay(skill.shootStopAssetLink,0);
         }
         super.Destroy();
      }
   }
}

