package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.Vector2D;
   
   public class SkillSeekControl extends SkillControl
   {
      
      private var _seekPos:Vector2D;
      
      private var _car:CarBase;
      
      private var _seekTarget:GameObject;
      
      public function SkillSeekControl(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc2_:int = this.gameObject.parentGameObject.campId;
         _seekPos = new Vector2D(0,0);
         var _loc1_:GameObject = GameFrame.battleModelManager.getManInNearView(this.gameObject.Position,_loc2_,false,this._parent.hasNoHideEffect());
         _seekTarget = _loc1_;
         _car = new CarBase();
         _car.Position = this.gameObject.Position.clone();
         _car.MaxSpeed = this.skill.shootSpeed;
         _car.Velocity = new Vector2D(this.rigidbody.Velocity.x,this.rigidbody.Velocity.y);
         _car.MaxForce = 10;
         if(!_seekTarget)
         {
            Debug.Log("找不到_seekTarget，seekPos用0,0代替.");
         }
         this.rigidbody.Velocity = Vector2D.zero;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(_car)
         {
            if(_seekTarget)
            {
               _seekPos.setXY(_seekTarget.Position.x,_seekTarget.Position.y);
            }
            _car.seek(_seekPos);
            _car.advanceTime(param1);
            _loc3_ = _car.Velocity.clone();
            _loc2_ = GameFrame.normalToBodyVelocity(_loc3_.x,_loc3_.y);
            _loc3_.setXY(_loc2_.x,_loc2_.y);
            this.rigidbody.Velocity = _loc3_;
         }
         super.doInAdvance(param1);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(_car)
         {
            _car.Destroy();
         }
      }
   }
}

