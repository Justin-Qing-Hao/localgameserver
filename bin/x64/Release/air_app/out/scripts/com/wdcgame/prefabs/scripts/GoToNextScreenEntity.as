package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class GoToNextScreenEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _enters:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var t:int = 0;
      
      public function GoToNextScreenEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
            {
               _enters.push(param1.otherGameObject);
               onEnter();
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
            {
               _loc2_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc2_,1);
            }
         }
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         super.OnSensorOnGoing(param1);
         if(param1.body == this.body)
         {
            t = t + 1;
            if(t > 4)
            {
               if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
               {
               }
            }
         }
      }
      
      private function onEnter() : void
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(!(!_loc2_[_loc4_] || _loc2_[_loc4_].isDie || _loc2_[_loc4_].isNotJoinBattle))
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUservoId(_loc2_[_loc4_].Id);
               if(_enters.indexOf(_loc1_) < 0)
               {
                  return;
               }
            }
            _loc4_++;
         }
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         var _loc3_:Boolean = false;
         if(this._objectVo.properties.hasOwnProperty("showTip"))
         {
            _loc3_ = Boolean(this._objectVo.properties.showTip);
         }
         GameFrame.scene.GotoNexScreenByTrigger(this._objectVo);
      }
   }
}

