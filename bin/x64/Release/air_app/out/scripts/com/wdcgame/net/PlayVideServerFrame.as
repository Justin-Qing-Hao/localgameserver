package com.wdcgame.net
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import flash.events.Event;
   import models.vo.BattleLevelParam;
   
   public class PlayVideServerFrame extends Singleton implements IAnimatable, IDelete
   {
      
      private var _keys:Array = [];
      
      private var _deleted:Boolean;
      
      private var k:int = 0;
      
      private var f:int = 0;
      
      private var _testArr:Array;
      
      private var id:int;
      
      private var _lastDate:Date;
      
      private var _elapsedTime:Number = 0;
      
      private var _frameRate:Number = 0;
      
      private var _tempFrameRate:Number = 0;
      
      public function PlayVideServerFrame()
      {
         super();
         if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvPVideo)
         {
            GameFrame.stage.addEventListener("enterFrame",onEnterFrame);
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isVideo)
         {
            GameFrame.stage.addEventListener("enterFrame",onEnterFrame);
         }
         this.id = Math.random() * 10000;
      }
      
      public static function getIns() : PlayVideServerFrame
      {
         return Singleton.getIns(PlayVideServerFrame);
      }
      
      public static function destroyIns() : void
      {
         return Singleton.destroyIns(PlayVideServerFrame);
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
         _keys.push(param1);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:int = 0;
         if(_deleted || GameFrame.current.isPaused)
         {
            _lastDate = null;
            return;
         }
         _loc3_ = 0.03333333333333333;
         var _loc2_:Date = new Date();
         if(!_lastDate)
         {
            _lastDate = _loc2_;
         }
         var _loc4_:Number = _loc2_.time - _lastDate.time;
         _lastDate = _loc2_;
         _elapsedTime += _loc4_;
         if(_elapsedTime < 33)
         {
            return;
         }
         _elapsedTime -= 33;
         if(GameFrame.activated == false)
         {
            _elapsedTime = 0;
         }
         if(_testArr)
         {
            k = k + 1;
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
            k = k + 1;
            if(k >= 2 - _frameRate)
            {
            }
            _loc5_ = this._frameRate + 1;
            while(_loc5_ > 0)
            {
               _loc5_--;
               send2();
            }
            _keys.length = 0;
            k = 0;
         }
      }
      
      private function send2() : void
      {
         var _loc2_:Object = PlayPvpVideoCmd.data.frames[0];
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:Object = {};
         _loc1_.frames = [];
         if(_loc2_ && _loc2_.currFrame == f)
         {
            _loc1_.frames.push(_loc2_);
            PlayPvpVideoCmd.data.frames.shift();
         }
         _loc1_.serFrameNum = f;
         ApplicationFacade.getInstance().sendNotification("qcOnReceive",{"message":_loc1_});
         f = f + 1;
      }
      
      private function send() : void
      {
         f += 2;
         var _loc2_:Object = PlayPvpVideoCmd.data.frames[0];
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:Object = {};
         _loc1_.frames = [];
         if(_loc2_.currFrame == f - 1)
         {
            _loc1_.frames.push(_loc2_);
            PlayPvpVideoCmd.data.frames.shift();
         }
         _loc2_ = PlayPvpVideoCmd.data.frames[0];
         if(_loc2_ && _loc2_.currFrame == f)
         {
            _loc1_.frames.push(_loc2_);
            PlayPvpVideoCmd.data.frames.shift();
         }
         _loc1_.serFrameNum = f;
         ApplicationFacade.getInstance().sendNotification("qcOnReceive",{"message":_loc1_});
      }
      
      public function Destroy() : void
      {
         _deleted = true;
         GameFrame.stage.removeEventListener("enterFrame",onEnterFrame);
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

