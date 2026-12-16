package com.wdcgame.engine.core
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.animation.Juggler;
   import com.wdcgame.engine.managers.BattleModelManagerBase;
   import com.wdcgame.engine.managers.BehaviorManager;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.net.SimulateServerFrame;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.ThrottleEvent;
   import flash.utils.getTimer;
   import models.managers.BattleModelManager;
   
   public class GameFrame
   {
      
      public static var stage:Stage;
      
      public static var juggler:Juggler;
      
      public static var juggler2:Juggler;
      
      public static var current:GameFrame;
      
      public static var FPS:int = 30;
      
      public static var mapLayer:Sprite;
      
      public static var time:Number = 0;
      
      public static var millisecond:int = 0;
      
      public static var PerTime:Number;
      
      public static var timeScale:Number = 1;
      
      private static var _battleModel:BattleModelManagerBase;
      
      private static var _scene:IScene;
      
      public static var activated:Boolean = true;
      
      public static var currThrottleState:String = "resume";
      
      public static var currThrottleFrameRate:Number = 30;
      
      public static var _throttleTime:Number = 0;
      
      private var _lastTime:int;
      
      private var _elapsedTime:Number;
      
      private var _onEnterFrameFunc:Function;
      
      private var _keyD:Function;
      
      private var _keyU:Function;
      
      private var _paused:Boolean;
      
      private var _input:Input;
      
      private var _otherAdvanceObject:IAnimatable;
      
      private var _hasEvent:Boolean;
      
      private var _stoped:Boolean;
      
      private var _lastDate:Date;
      
      private var _noAdvance:Boolean;
      
      private var _pauseCount:int = 0;
      
      public function GameFrame(param1:Stage, param2:Function, param3:Function, param4:Function)
      {
         super();
         _keyU = param4;
         _keyD = param3;
         FPS = 30;
         if(param3 != null)
         {
            param1.addEventListener("keyDown",param3);
         }
         if(param4 != null)
         {
            param1.addEventListener("keyUp",param4);
         }
         param1.addEventListener("deactivate",onDeactivate);
         param1.addEventListener("activate",onActivate);
         param1.addEventListener("throttle",onThrottle);
         _onEnterFrameFunc = param2;
         GameFrame.stage = param1;
         juggler = new Juggler();
         juggler.id = 1;
         juggler2 = new Juggler();
         juggler2.id = 2;
         current = this;
         PerTime = 1 / FPS;
         _input = new Input();
         _input.Init(param1);
      }
      
      public static function get scene() : IScene
      {
         return _scene;
      }
      
      public static function setScene(param1:IScene) : void
      {
         if(_scene)
         {
            if(scene)
            {
               scene.OnActivate(true);
            }
         }
         _scene = param1;
      }
      
      public static function getRealBodyVelocityRatio() : Number
      {
         return 1 / GameFrame.FPS / Nape.Ins.deltaTime;
      }
      
      public static function frameToBodyVelocity(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = Vector2D.weak(param1,param2);
         _loc3_.x = _loc3_.x * FPS * GameFrame.getRealBodyVelocityRatio();
         _loc3_.y = _loc3_.y * FPS * GameFrame.getRealBodyVelocityRatio();
         return _loc3_;
      }
      
      public static function normalToBodyVelocityNumber(param1:Number) : Number
      {
         return param1 * GameFrame.getRealBodyVelocityRatio();
      }
      
      public static function normalToBodyVelocity(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = Vector2D.weak(param1,param2);
         _loc3_.x *= GameFrame.getRealBodyVelocityRatio();
         _loc3_.y *= GameFrame.getRealBodyVelocityRatio();
         return _loc3_;
      }
      
      public static function normalToBodyVelocityWeak(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = Vector2D.getV2(param1,param2);
         _loc3_.x *= GameFrame.getRealBodyVelocityRatio();
         _loc3_.y *= GameFrame.getRealBodyVelocityRatio();
         return _loc3_;
      }
      
      public static function bodyToNormalVeloctiy(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = Vector2D.weak(param1,param2);
         _loc3_.x /= GameFrame.getRealBodyVelocityRatio();
         _loc3_.y /= GameFrame.getRealBodyVelocityRatio();
         return _loc3_;
      }
      
      public static function bodyToNormalVeloctiyWeak(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = Vector2D.getV2(param1,param2);
         _loc3_.x /= GameFrame.getRealBodyVelocityRatio();
         _loc3_.y /= GameFrame.getRealBodyVelocityRatio();
         return _loc3_;
      }
      
      public static function getTime() : Number
      {
         return time;
      }
      
      public static function setBattleModelManager(param1:BattleModelManagerBase) : void
      {
         _battleModel = param1;
      }
      
      public static function get battleModelManager() : BattleModelManagerBase
      {
         return _battleModel;
      }
      
      public function get noAdvance() : Boolean
      {
         return _noAdvance;
      }
      
      public function set otherAdvanceObject(param1:IAnimatable) : void
      {
         _otherAdvanceObject = param1;
      }
      
      public function get isPaused() : Boolean
      {
         return _paused;
      }
      
      private function onActivate(param1:Event) : void
      {
         GameFrame.activated = true;
         if(scene)
         {
            scene.OnActivate(true);
         }
      }
      
      private function onDeactivate(param1:Event) : void
      {
         GameFrame.activated = false;
         if(scene)
         {
            scene.OnActivate(false);
         }
      }
      
      public function start() : void
      {
         if(_hasEvent == false)
         {
            stage.addEventListener("enterFrame",onEnterFrame);
         }
         _lastTime = getTimer();
         _lastDate = new Date();
         _hasEvent = true;
      }
      
      public function removeEnterFrame() : void
      {
         stage.removeEventListener("enterFrame",onEnterFrame);
         _lastTime = getTimer();
         _lastDate = new Date();
         _hasEvent = false;
      }
      
      public function Manual() : void
      {
         onEnterFrame(null);
      }
      
      public function destroy() : void
      {
         stage.removeEventListener("enterFrame",onEnterFrame);
         stage.removeEventListener("keyDown",this._keyD);
         stage.removeEventListener("keyUp",this._keyU);
         stage.removeEventListener("deactivate",onDeactivate);
         stage.removeEventListener("activate",onActivate);
         stage.removeEventListener("throttle",onThrottle);
         juggler.Clear();
         juggler2.Clear();
         BuffManager.getIns().destroy();
      }
      
      public function stop() : void
      {
         _paused = true;
         if(GameFrame.battleModelManager)
         {
            if(GameFrame.battleModelManager.levelInfo)
            {
               if(!GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  if(!GameFrame.battleModelManager.levelInfo.isVideo)
                  {
                     if(GameFrame.scene)
                     {
                        if(!GameFrame.scene.Deleted)
                        {
                           if(this._otherAdvanceObject is FrameHandler)
                           {
                              this._otherAdvanceObject.advanceTime(-1);
                              SimulateServerFrame.getIns().addSendKey(null);
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(_paused || _stoped)
         {
            return;
         }
         var _loc2_:Number = getTimer();
         var _loc3_:Number = _loc2_ - _lastTime;
         _elapsedTime += _loc3_;
         _lastTime = _loc2_;
         _loc3_ = 1 / FPS;
         if(!_noAdvance)
         {
            if(Nape.Ins)
            {
               Nape.Ins.step();
            }
            if(_otherAdvanceObject)
            {
               _otherAdvanceObject.advanceTime(time);
            }
            _input.advanceTime(_loc3_);
            if(BattleModelManager.openjuggler)
            {
               juggler.advanceTime(_loc3_);
            }
            BuffManager.getIns().advanceTime(_loc3_);
            BehaviorManager.getIns().advanceTime(_loc3_);
         }
         juggler2.advanceTime(_loc3_);
         if(!_noAdvance)
         {
            if(_onEnterFrameFunc != null)
            {
               _onEnterFrameFunc.call(null,_loc3_);
            }
            time += _loc3_;
            time = Math.round(time * 10000) / 10000;
            millisecond += int(1000 * _loc3_);
         }
      }
      
      public function Switch() : void
      {
         _paused = !_paused;
         if(_paused)
         {
            Pause();
         }
         else
         {
            Resume();
         }
      }
      
      public function Pause() : void
      {
         SimpleTextLog.getIns().log("11111111111111Pause");
         stop();
      }
      
      public function Play() : void
      {
         _stoped = false;
         Resume();
      }
      
      public function Stop() : void
      {
         _stoped = true;
      }
      
      public function Resume() : void
      {
         if(this._pauseCount == 0)
         {
            _paused = false;
         }
      }
      
      public function Clear() : void
      {
         juggler.Clear();
         juggler2.Clear();
         if(Nape.Ins)
         {
            Nape.Ins.Clear();
         }
      }
      
      public function NoAdvance(param1:Boolean = true) : void
      {
         _noAdvance = param1;
         if(!param1)
         {
            if(GameFrame.battleModelManager)
            {
               if(GameFrame.battleModelManager.levelInfo)
               {
                  if(!GameFrame.battleModelManager.levelInfo.isMultiplayer)
                  {
                     if(!GameFrame.battleModelManager.levelInfo.isVideo)
                     {
                        if(GameFrame.scene)
                        {
                           if(!GameFrame.scene.Deleted)
                           {
                              if(this._otherAdvanceObject is FrameHandler)
                              {
                                 this._otherAdvanceObject.advanceTime(-2);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      protected function onThrottle(param1:ThrottleEvent) : void
      {
         SimpleTextLog.getIns().log2("onThrottle",param1.state,param1.targetFrameRate);
         GameFrame.currThrottleState = param1.state;
         GameFrame.currThrottleFrameRate = param1.targetFrameRate;
         _throttleTime = 0;
      }
      
      public function AddPause() : void
      {
         _pauseCount = _pauseCount + 1;
      }
      
      public function RmovePause() : void
      {
         _pauseCount = _pauseCount - 1;
         if(_pauseCount < 0)
         {
            _pauseCount = 0;
         }
      }
   }
}

