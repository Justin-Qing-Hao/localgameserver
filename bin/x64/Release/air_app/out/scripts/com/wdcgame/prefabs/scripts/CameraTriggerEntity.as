package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class CameraTriggerEntity extends ComponentBase
   {
      
      public static var Camers:Vector.<CameraTriggerEntity> = new Vector.<CameraTriggerEntity>();
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      public function CameraTriggerEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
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
               onEnter();
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
            {
               onExit();
            }
         }
      }
      
      private function onEnter() : void
      {
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         Camers.push(this);
         checkUseZoom();
      }
      
      private function onExit() : void
      {
         var _loc1_:int = Camers.indexOf(this);
         if(_loc1_ > -1)
         {
            Camers.splice(_loc1_,1);
         }
         checkUseZoom();
      }
      
      private function checkUseZoom() : void
      {
         var _loc1_:Number = 1;
         if(Camers.length > 0)
         {
            _loc1_ = Number(Camers[0].objectVo.properties["zoom"]);
         }
         Camera2.Ins.ZoomTo(_loc1_);
      }
   }
}

