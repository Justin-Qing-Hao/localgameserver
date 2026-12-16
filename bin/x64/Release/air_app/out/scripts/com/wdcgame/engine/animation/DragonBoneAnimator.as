package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.core.GameData;
   import com.wdcgame.engine.core.GameFrame;
   import dragonBones.Armature;
   import dragonBones.fast.FastArmature;
   import flash.display.Sprite;
   import models.managers.DragonBoneManager;
   
   public class DragonBoneAnimator extends Animator
   {
      
      private var _armature:Armature;
      
      private var _currState:*;
      
      private var _fastArmature:FastArmature;
      
      public var fixedTime:Boolean;
      
      public function DragonBoneAnimator()
      {
         super();
      }
      
      override public function addArmature(param1:Armature) : void
      {
         _armature = param1;
         DragonBoneManager.getIns().addOtherArmature(param1);
      }
      
      public function addFastArmature(param1:FastArmature, param2:Array) : void
      {
         _fastArmature = param1;
         _fastArmature.enableAnimationCache(12,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(fixedTime)
         {
            param1 = 0.033;
         }
         var _loc2_:Boolean = this._fastArmature || this._armature;
         if(_loc2_)
         {
            _loc2_.advanceTime(param1 * this.timeScale);
         }
      }
      
      override public function get Display() : Sprite
      {
         var _loc1_:Boolean = this._fastArmature || this._armature;
         return _loc1_.display as Sprite;
      }
      
      override public function Play(param1:String) : void
      {
         var _loc2_:Boolean = this._fastArmature || this._armature;
         _loc2_.animation.timeScale = GameFrame.timeScale;
         _currentAnimationName = param1;
         _currState = _loc2_.animation.gotoAndPlay(param1);
      }
      
      override public function Stop() : void
      {
         var _loc1_:Boolean = this._fastArmature || this._armature;
         _loc1_.animation.stop();
      }
      
      override public function GodAndPlay(param1:String, param2:int) : void
      {
         Play(param1);
         var _loc3_:int = 1;
         if(param2 == 1)
         {
            _loc3_ = 0;
         }
         _currState.setPlayTimes(_loc3_);
      }
      
      override public function hasAnimation(param1:String) : Boolean
      {
         var _loc2_:Boolean = this._fastArmature || this._armature;
         return _loc2_.animation.animationList.indexOf(param1) > -1;
      }
      
      override public function get isComplete() : Boolean
      {
         var _loc1_:Boolean = this._fastArmature || this._armature;
         if(this._fastArmature)
         {
            return _fastArmature.animation.isComplete;
         }
         if(_loc1_.animation.movementID == null)
         {
            return false;
         }
         return _armature.animation.isComplete;
      }
      
      public function get armature() : Armature
      {
         return _armature;
      }
      
      public function get fastArmature() : FastArmature
      {
         return _fastArmature;
      }
      
      public function setArmature(param1:Armature) : void
      {
         _armature = param1;
      }
      
      override public function get TotalFrame() : int
      {
         if(_currState)
         {
            return _currState.totalTime * GameData.FPS;
         }
         return -1;
      }
      
      override public function get currentFrame() : int
      {
         if(_currState)
         {
            return CurrentTime / 0.033;
         }
         return -1;
      }
      
      override public function Pause() : void
      {
         _currState.stop();
      }
      
      override public function Resume() : void
      {
         _currState.play();
      }
      
      override public function get CurrentTime() : Number
      {
         if(_currState)
         {
            return _currState.currentTime;
         }
         return -1;
      }
      
      override public function gotoAndStop(param1:int) : void
      {
         super.gotoAndStop(param1);
         this._armature.resetAnimation();
      }
      
      override public function get TotalTime() : Number
      {
         if(_currState)
         {
            return _currState.totalTime;
         }
         return 0;
      }
      
      override public function dispose() : void
      {
         if(this._armature)
         {
            this._armature.dispose();
         }
      }
   }
}

