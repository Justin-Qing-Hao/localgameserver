package com.wdcgame.events
{
   import flash.events.Event;
   
   public class MyEvent extends Event
   {
      
      public static const ORDER:String = "ORDER";
      
      public static const ORDER_other:String = "ORDER_other";
      
      public static const DESK_INFO:String = "deskinfo";
      
      public static const GAME_OVER:String = "gameover";
      
      public static const NEXT:String = "next";
      
      public static const PREV:String = "prev";
      
      public static const STOP:String = "stop";
      
      public static const PLAY:String = "play";
      
      public static const PAUSE:String = "pause";
      
      public static const OPEN:String = "open";
      
      public static const PROGRESS:String = "progress";
      
      public static const ITEM_CLICK:String = "itemClick";
      
      public static const LOADER_COMPLETE:String = "loaderComplete";
      
      public static const SELECTED:String = "selected";
      
      public var data:*;
      
      public function MyEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.data = param2;
      }
      
      override public function clone() : Event
      {
         return new MyEvent(type,data,bubbles,cancelable);
      }
   }
}

