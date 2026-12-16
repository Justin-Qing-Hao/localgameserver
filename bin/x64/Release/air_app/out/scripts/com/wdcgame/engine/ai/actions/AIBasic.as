package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.qc.QCOnServerFrame;
   
   public class AIBasic implements IAnimatable
   {
      
      private static var _ID:int = 0;
      
      protected var target:IAIUnit;
      
      protected var _nowTime:Number = 0;
      
      protected var _now1Time:Number = 0;
      
      protected var _totalTime:Number;
      
      private var _deleted:Boolean;
      
      private var _name:int;
      
      public var parentNode:INode;
      
      private var _isPause:Boolean;
      
      public function AIBasic(param1:IAIUnit, param2:Number = 2147483647)
      {
         super();
         this.target = param1;
         this._totalTime = param2;
         _name = ++_ID;
         _nowTime = 0;
         init();
      }
      
      public function get isPause() : Boolean
      {
         return _isPause;
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function get name() : int
      {
         return _name;
      }
      
      protected function init() : void
      {
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_deleted)
         {
            return;
         }
         if(target.deleted)
         {
            destroy();
            return;
         }
         if(target.Ver == 2)
         {
            AIDebug.Log(this,_nowTime);
            if(_nowTime >= _totalTime)
            {
               AIDebug.Log("aibasic",this,"_nowTime=" + _nowTime,"totalTime=" + _totalTime);
               exit();
               return;
            }
            if(target.CanAI == false)
            {
               stop();
               return;
            }
            _nowTime += param1;
            _now1Time += param1;
            if(this.target.CanAI)
            {
               doInAdvance();
               if(_now1Time >= 1)
               {
                  _now1Time -= 1;
                  do1InAdvance();
               }
            }
            else
            {
               stop();
            }
         }
         else
         {
            if(_nowTime >= _totalTime || target.CanAI == false)
            {
               destroy();
               return;
            }
            _nowTime += param1;
            _now1Time += param1;
            if(this.target.CanAI)
            {
               doInAdvance();
               if(_now1Time >= 1)
               {
                  _now1Time -= 1;
                  do1InAdvance();
               }
            }
            else
            {
               destroy();
            }
         }
      }
      
      protected function do1InAdvance() : void
      {
      }
      
      protected function doInAdvance() : void
      {
      }
      
      public function destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         doInDeleted();
         GameFrame.juggler.remove(this);
         target.StopAI(this);
      }
      
      protected function doInDeleted() : void
      {
      }
      
      public function clear() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function pause() : void
      {
         _isPause = true;
         if(_deleted == false)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function start() : void
      {
         if(target && target.Ver == 2)
         {
            if(_isPause)
            {
               exit();
               return;
            }
            if(_deleted == false)
            {
               GameFrame.juggler.add(this);
            }
         }
         else
         {
            if(_isPause)
            {
               GameFrame.juggler.add(this);
               return;
            }
            if(_deleted == false)
            {
               GameFrame.juggler.add(this);
            }
         }
      }
      
      public function exit() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         doInDeleted();
         GameFrame.juggler.remove(this);
         target.ExitAI(this);
      }
      
      public function stop() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         doInDeleted();
         GameFrame.juggler.remove(this);
         target.StopAI(this);
      }
   }
}

