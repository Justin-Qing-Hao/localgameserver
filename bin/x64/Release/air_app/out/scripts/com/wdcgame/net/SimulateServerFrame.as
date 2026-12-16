package com.wdcgame.net
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import models.managers.CommandModelManager;
   import models.vo.BattleLevelParam;
   
   public class SimulateServerFrame extends Singleton implements IAnimatable, IDelete
   {
      
      private var _keys:Array = [];
      
      private var _saveKeys:Array = [];
      
      private var _deleted:Boolean;
      
      private var _frames:Array = [];
      
      private var _frameObj:Object = {};
      
      private var k:int = 0;
      
      private var _testArr:Array;
      
      private var id:int;
      
      private var _lastDate:Date;
      
      private var _elapsedTime:Number = 0;
      
      private var _frameRate:Number = 0;
      
      private var _tempFrameRate:Number = 0;
      
      private var f:int;
      
      private var _zm5PausePinged:Boolean = false;
      
      private var _zm5EnterPinged:Boolean = false;
      
      public function SimulateServerFrame()
      {
         super();
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer == false)
         {
            if(GameFrame.battleModelManager.levelInfo.isVideo == false)
            {
               GameFrame.stage.addEventListener("enterFrame",onEnterFrame);
            }
         }
         if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvPRobot || BattleLevelParam(GameFrame.battleModelManager.levelInfo).isLh && BattleLevelParam(GameFrame.battleModelManager.levelInfo).isVideo == false)
         {
            GameFrame.stage.addEventListener("enterFrame",onEnterFrame);
         }
         this.id = Math.random() * 10000;
         this.f = 0;
      }
      
      public static function getIns() : SimulateServerFrame
      {
         return Singleton.getIns(SimulateServerFrame);
      }
      
      public static function destroyIns() : void
      {
         return Singleton.destroyIns(SimulateServerFrame);
      }
      
      public function get frames() : Array
      {
         return this._frames.concat([{"currFrame":this.f}]);
      }
      
      public function get frameRate() : Number
      {
         return _frameRate;
      }
      
      public function advanceTime(param1:Number) : void
      {
         onEnterFrame(null);
      }
      
      public function addSendKey(param1:Object) : void
      {
         if(!param1)
         {
            this._keys.length = 0;
            return;
         }
         if(GameFrame.battleModelManager)
         {
            if(GameFrame.battleModelManager.levelInfo)
            {
               if(!GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  if(!GameFrame.battleModelManager.levelInfo.isVideo)
                  {
                     if(GameFrame.current.isPaused)
                     {
                        return;
                     }
                  }
               }
            }
         }
         _keys.push(param1);
      }
      
      public function saveSendKey(param1:Object) : void
      {
         var _loc3_:int = 0;
         if(_frameObj.hasOwnProperty(this.f) == false)
         {
            _frameObj[this.f] = {
               "playerOper":[{
                  "objs":[],
                  "keys":[],
                  "playerIdIndex":param1.uid
               }],
               "currFrame":this.f,
               "serFrameNum":this.f
            };
            _frames.push(_frameObj[this.f]);
         }
         var _loc2_:Object = _frameObj[this.f].playerOper[0];
         _loc3_ = 0;
         while(_loc3_ < param1.objs.length)
         {
            _loc2_.objs.push(param1.objs[_loc3_]);
            _loc3_++;
         }
         _loc2_.keys.push(param1.key);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Date;
         var _loc4_:Number;
         var _loc3_:Number = Number(NaN);
         if(!_zm5EnterPinged)
         {
            _zm5EnterPinged = true;
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5fz/ENTER_F0"));
            }
            catch(ze:*)
            {
            }
         }
         if(_deleted || GameFrame.current.isPaused)
         {
            if(!_deleted && GameFrame.current.isPaused && f < 60)
            {
               try
               {
                  CommandModelManager.resume();
                  GameFrame.current.Play();
                  if(!_zm5PausePinged)
                  {
                     _zm5PausePinged = true;
                     new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5fz/AUTORESUME_F" + f));
                  }
               }
               catch(ze2:*)
               {
                  if(!_zm5PausePinged)
                  {
                     _zm5PausePinged = true;
                     try
                     {
                        new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5fz/PAUSEFAIL_F" + f));
                     }
                     catch(ze4:*)
                     {
                     }
                  }
               }
            }
            _lastDate = null;
            return;
         }
         _loc3_ = 0.03333333333333333;
         _loc2_ = new Date();
         if(!_lastDate)
         {
            _lastDate = _loc2_;
         }
         _loc4_ = _loc2_.time - _lastDate.time;
         _lastDate = _loc2_;
         _elapsedTime += _loc4_;
         if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
         {
            GameFrame._throttleTime += _loc4_;
         }
         if(_elapsedTime < 33)
         {
            return;
         }
         _elapsedTime -= 33;
         GameFrame._throttleTime -= 33;
         if(GameFrame.activated == false)
         {
            _elapsedTime = 0;
         }
         if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isLh && BattleLevelParam(GameFrame.battleModelManager.levelInfo).isVideo == false)
         {
            send2();
         }
         else
         {
            send1();
         }
      }
      
      private function send2() : void
      {
         var _loc2_:Object = {
            "message":_frameObj[this.f],
            "serFrameNum":this.f
         };
         QCOnServerFrame.BU_Frame = false;
         var _loc1_:Object = _loc2_;
         var _loc3_:Object = _loc1_.message;
         if(!_loc3_)
         {
            _loc3_ = {
               "frames":[],
               "serFrameNum":_loc1_.serFrameNum
            };
            _loc1_.message = _loc3_;
         }
         else
         {
            _loc3_.frames = [{"playerOper":_loc1_.message.playerOper}];
         }
         if(_testArr)
         {
            k += 1;
            if(k > _testArr[0])
            {
               _testArr.shift();
               ApplicationFacade.getInstance().sendNotification("qcOnReceive",_loc2_);
               _keys.length = 0;
               k = 0;
               if(_testArr.length == 0)
               {
                  _testArr = null;
               }
            }
         }
         else
         {
            k += 1;
            if(k >= 1)
            {
               ApplicationFacade.getInstance().sendNotification("qcOnReceive",_loc2_);
               _keys.length = 0;
               k = 0;
            }
            ++this.f;
            _tempFrameRate += _frameRate;
            while(_tempFrameRate > 1)
            {
               _tempFrameRate -= 1;
               ApplicationFacade.getInstance().sendNotification("qcOnReceive",_loc2_);
            }
            while(GameFrame._throttleTime > 33)
            {
               GameFrame._throttleTime -= 33;
               if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
               {
                  ApplicationFacade.getInstance().sendNotification("qcOnReceive",_loc2_);
               }
            }
         }
      }
      
      private function send1() : void
      {
         if(_testArr)
         {
            k += 1;
            if(k > _testArr[0])
            {
               _testArr.shift();
               ApplicationFacade.getInstance().sendNotification("OnReceive",_keys);
               _keys.length = 0;
               k = 0;
               if(_testArr.length == 0)
               {
                  _testArr = null;
               }
            }
         }
         else
         {
            k += 1;
            if(k >= 1)
            {
               ApplicationFacade.getInstance().sendNotification("OnReceive",_keys);
               _keys.length = 0;
               k = 0;
            }
            ++this.f;
            _tempFrameRate += _frameRate;
            while(_tempFrameRate > 1)
            {
               _tempFrameRate -= 1;
               ApplicationFacade.getInstance().sendNotification("OnReceive",_keys);
            }
            while(GameFrame._throttleTime > 33)
            {
               GameFrame._throttleTime -= 33;
               if(GameFrame.currThrottleState != "resume" && GameFrame.currThrottleFrameRate < 30)
               {
                  ApplicationFacade.getInstance().sendNotification("OnReceive",_keys);
               }
            }
         }
      }
      
      public function Destroy() : void
      {
         _deleted = true;
         GameFrame.stage.removeEventListener("enterFrame",onEnterFrame);
         this._frames = null;
         this._frameObj = null;
      }
      
      public function Slow() : void
      {
         _testArr = [1,2,3,3,4,4,5,5,4,4,3,2,1,1,0,0,0];
      }
      
      public function Start() : void
      {
         GameFrame.stage.addEventListener("enterFrame",onEnterFrame);
      }
      
      public function SetFrameRate(param1:Number) : void
      {
         _frameRate = param1;
      }
   }
}

