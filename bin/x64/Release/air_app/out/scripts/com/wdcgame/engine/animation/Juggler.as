package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class Juggler implements IAnimatable
   {
      
      private var _animatables:Vector.<IAnimatable>;
      
      private var _flagClear:Boolean;
      
      public var id:int;
      
      public function Juggler()
      {
         super();
         _animatables = new Vector.<IAnimatable>();
      }
      
      public function get animatables() : Vector.<IAnimatable>
      {
         return _animatables;
      }
      
      public function add(param1:IAnimatable) : void
      {
         if(param1 != null && _animatables.indexOf(param1) == -1)
         {
            _animatables.push(param1);
            if(param1 is EventDispatcher)
            {
            }
         }
      }
      
      public function delayCall(param1:Function, param2:Number, ... rest) : DelayedCall
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc4_:DelayedCall = new DelayedCall(param1,param2,rest);
         add(_loc4_);
         _loc4_.addEventListener("removedFromStage",onRemove);
         return _loc4_;
      }
      
      protected function onRemove(param1:Event) : void
      {
         remove(param1.target as IAnimatable);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc4_:IAnimatable = null;
         var _loc2_:int = int(_animatables.length);
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _animatables[_loc5_];
            if(_loc4_)
            {
               if(_loc3_ != _loc5_)
               {
                  _animatables[_loc3_] = _loc4_;
                  _animatables[_loc5_] = null;
               }
               _loc4_.advanceTime(param1);
               _loc3_++;
            }
            _loc5_++;
         }
         if(_loc3_ != _loc5_)
         {
            if(_loc3_ != _loc5_)
            {
               _loc2_ = int(_animatables.length);
               while(_loc5_ < _loc2_)
               {
                  _animatables[_loc3_++] = _animatables[_loc5_++];
               }
               _animatables.length = _loc3_;
            }
         }
         if(_flagClear)
         {
            this._animatables.length = 0;
            _flagClear = false;
         }
      }
      
      public function remove(param1:IAnimatable) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = this._animatables.indexOf(param1);
            if(_loc2_ != -1)
            {
               this._animatables[_loc2_] = null;
               if(param1 is SkillEntity)
               {
               }
            }
         }
      }
      
      public function Clear() : void
      {
         _flagClear = true;
      }
   }
}

