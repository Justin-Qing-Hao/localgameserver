package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.BitmapClip;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.textures.Texture;
   import dragonBones.Armature;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import models.managers.CacheManager;
   
   public class Animator extends ComponentBase implements IAnimatable
   {
      
      private var _dict:Dictionary = new Dictionary();
      
      protected var _currentClip:IAniClip;
      
      private var _currentFrame:int;
      
      private var _isComplete:Boolean;
      
      private var _fps:int = 30;
      
      protected var _currentAnimationName:String;
      
      public var cacheName:String;
      
      public var timeScale:Number = 1;
      
      public function Animator()
      {
         super();
      }
      
      public function init() : void
      {
         this._deleted = false;
      }
      
      public function get isComplete() : Boolean
      {
         _isComplete = false;
         if(_currentClip)
         {
            _isComplete = _currentClip.isComplete;
         }
         return _isComplete;
      }
      
      public function get currentFrame() : int
      {
         if(_currentClip)
         {
            return _currentClip.currentFrame;
         }
         return -1;
      }
      
      public function get TotalFrame() : int
      {
         if(_currentClip)
         {
            return _currentClip.totalFrame;
         }
         return -1;
      }
      
      public function get CurrentTime() : Number
      {
         if(_currentClip)
         {
            return _currentClip.currentTime;
         }
         return 0;
      }
      
      public function get TotalTime() : Number
      {
         return 0;
      }
      
      public function get Fps() : int
      {
         return _fps;
      }
      
      public function set Fps(param1:int) : void
      {
         _fps = param1;
      }
      
      public function get dict() : Dictionary
      {
         return _dict;
      }
      
      public function get currentAnimationName() : String
      {
         return _currentAnimationName;
      }
      
      public function addClip(param1:String, param2:IAniClip) : void
      {
         _dict[param1] = param2;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_currentClip)
         {
            _currentClip.advanceTime(param1 * GameFrame.timeScale);
         }
      }
      
      public function Play(param1:String) : void
      {
         removeCurrent();
         _currentClip = getClip(param1);
         _currentClip.Fps = this.Fps;
         _currentClip.Play();
         if(_currentClip.totalFrame == 1)
         {
            _currentClip.Pause();
         }
         Display.addChild(_currentClip as Sprite);
         _currentAnimationName = param1;
      }
      
      public function DirectPlay(param1:Class, param2:int) : void
      {
      }
      
      public function getClip(param1:String) : IAniClip
      {
         return _dict[param1];
      }
      
      public function hasAnimation(param1:String) : Boolean
      {
         return getClip(param1) != null ? true : false;
      }
      
      public function GodAndPlay(param1:String, param2:int) : void
      {
         var _loc3_:AnimationClip = _dict[param1];
         if(_loc3_)
         {
         }
         _loc3_.loop = param2;
         Play(param1);
      }
      
      public function RePlay() : void
      {
         if(_currentClip)
         {
            _currentClip.GotoAndPlay(1);
         }
      }
      
      private function removeCurrent() : void
      {
         if(_currentClip)
         {
            _currentClip.Clear();
         }
         _currentClip = null;
      }
      
      public function Stop() : void
      {
         _currentClip.Stop();
      }
      
      public function Pause() : void
      {
         _currentClip.Pause();
      }
      
      public function gotoAndStop(param1:int) : void
      {
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         _currentClip.GotoAndPlay(param1);
      }
      
      public function Resume() : void
      {
         _currentClip.Resume();
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(this.cacheName)
         {
            this.Stop();
            CacheManager.getIns().putSkillView(this.cacheName,this);
         }
         else
         {
            for each(var _loc1_:IAniClip in _dict)
            {
               _loc1_.Destroy();
            }
            _dict = null;
         }
      }
      
      public function addArmature(param1:Armature) : void
      {
      }
      
      public function addReplaceClick(param1:String, param2:Vector.<Texture>) : void
      {
         var _loc3_:BitmapClip = new BitmapClip(param2);
         _loc3_.loop = getAnimationLoop(param1);
         _loc3_.totalTime = 0;
         this.addClip(param1,_loc3_);
      }
      
      protected function getAnimationLoop(param1:String) : int
      {
         var _loc2_:int = 1;
         if(param1 != "idle")
         {
            if(param1 == "jumpNormal")
            {
               _loc2_ = 0;
            }
            else if(param1 == "dead" || param1 == "dead1" || param1 == "dead2" || param1 == "attack1" || param1 == "attack2" || param1 == "attack3" || param1 == "attack4" || param1 == "attack5" || param1 == "skill1" || param1 == "skill2" || param1 == "skill3" || param1 == "skill4" || param1 == "skill5")
            {
               _loc2_ = 0;
            }
         }
         return _loc2_;
      }
      
      public function dispose() : void
      {
      }
   }
}

