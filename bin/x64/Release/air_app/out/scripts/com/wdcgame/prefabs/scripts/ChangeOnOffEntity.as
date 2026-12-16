package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class ChangeOnOffEntity extends ComponentBase
   {
      
      private var _ani:Animator;
      
      private var objectVo:ObjectVO;
      
      private var _currentState:String;
      
      private var _stateArr:Array;
      
      private var _aniLoopMode:Array;
      
      public function ChangeOnOffEntity(param1:ObjectVO)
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
         var _loc1_:String = null;
         var _loc2_:int = 0;
         super.Awake();
         _ani = this.gameObject.getComponent(Animator) as Animator;
         if(objectVo.properties["states"] == undefined)
         {
            throw new NullError(this.objectVo.name + "-stateArr=null");
         }
         _stateArr = String(objectVo.properties["states"]).split(";");
         _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
         if(objectVo.properties["firstSate"])
         {
            setCurrentState(objectVo.properties["firstSate"],0);
            _loc1_ = _stateArr.shift();
            _stateArr.push(_loc1_);
            _loc2_ = _aniLoopMode.shift();
            _aniLoopMode.push(_loc2_);
            _currentState = _loc1_;
         }
         else
         {
            play();
         }
         if(objectVo.properties.hasOwnProperty("gotoPlayFrame"))
         {
            this._ani.gotoAndPlay(objectVo.properties.gotoPlayFrame);
         }
      }
      
      public function InitState(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(objectVo.properties["firstSate"])
         {
            _stateArr = String(objectVo.properties["states"]).split(";");
            _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
            setCurrentState(objectVo.properties["firstSate"],0);
            _loc2_ = 0;
            while(_loc2_ < param1)
            {
               _loc3_ = _stateArr.shift();
               _stateArr.push(_loc3_);
               _loc4_ = _aniLoopMode.shift();
               _aniLoopMode.push(_loc4_);
               _loc2_++;
            }
            _currentState = _loc3_;
         }
      }
      
      private function play() : void
      {
         var _loc1_:String = _stateArr.shift();
         _stateArr.push(_loc1_);
         var _loc2_:int = _aniLoopMode.shift();
         _aniLoopMode.push(_loc2_);
         setCurrentState(_loc1_,_loc2_);
      }
      
      private function setCurrentState(param1:String, param2:int) : void
      {
         _currentState = param1;
         _ani.GodAndPlay(param1,param2);
      }
      
      public function ToPlaySate(param1:String, param2:int) : void
      {
         setCurrentState(param1,param2);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         play();
      }
      
      override public function TriggerOut(param1:Object) : void
      {
         super.TriggerOut(param1);
      }
   }
}

