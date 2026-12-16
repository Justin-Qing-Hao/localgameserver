package com.wdcgame.engine.animation
{
   public interface IAniClip
   {
      
      function Play() : void;
      
      function Stop() : void;
      
      function Pause() : void;
      
      function Resume() : void;
      
      function Clear() : void;
      
      function GotoAndStop(param1:int) : void;
      
      function GotoAndPlay(param1:int) : void;
      
      function advanceTime(param1:Number) : void;
      
      function Destroy() : void;
      
      function get isComplete() : Boolean;
      
      function get currentFrame() : int;
      
      function get currentTime() : Number;
      
      function get totalFrame() : int;
      
      function set Fps(param1:int) : void;
      
      function get Fps() : int;
      
      function set smoothing(param1:Boolean) : void;
      
      function get loop() : int;
      
      function set loop(param1:int) : void;
   }
}

