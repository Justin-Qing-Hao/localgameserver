package com.wdcgame.engine.model
{
   import flash.events.Event;
   
   public class GameEvent extends Event
   {
      
      public static const STOP_WALK:String = "stopWalk";
      
      public static const STOP_WALK_BACK:String = "stopWalkBack";
      
      public static const STOP_IDLE:String = "stopIdle";
      
      public static const STOP_SEEK:String = "stopSeek";
      
      public static const STOP_ATTACK:String = "stopAttack";
      
      public static const STOP_AWAY:String = "stopAway";
      
      public static const ALL:String = "all";
      
      public var data:*;
      
      public function GameEvent(param1:String, param2:*, param3:Boolean = false, param4:Boolean = false)
      {
         this.data = param2;
         super(param1,param3,param4);
      }
      
      override public function clone() : Event
      {
         return new GameEvent(type,this.data,bubbles,cancelable);
      }
   }
}

