package com.wdcgame.engine.entitys
{
   import com.wdcgame.engine.display.GameObject;
   
   public interface IViewControl
   {
      
      function get views() : Vector.<GameObject>;
      
      function Check() : void;
      
      function Refresh() : void;
   }
}

