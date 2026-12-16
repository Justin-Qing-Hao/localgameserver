package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class GoNextScreenTriggerEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _nextScreen:int;
      
      public function GoNextScreenTriggerEntity(param1:ObjectVO)
      {
         this._objectVo = param1;
         this._nextScreen = param1.properties["screen"];
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         var _loc1_:int = GameFrame.battleModelManager.levelInfo.nowScreen;
         if(this._nextScreen == _loc1_)
         {
            onEnter();
         }
      }
      
      private function onEnter() : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc3_ = this._objectVo.properties["triggerNames"].split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc1_ = _loc3_[_loc4_];
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               _loc2_.TriggerIn(this.gameObject);
               _loc4_++;
            }
         }
      }
   }
}

