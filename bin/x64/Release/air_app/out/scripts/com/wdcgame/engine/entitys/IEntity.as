package com.wdcgame.engine.entitys
{
   import com.wdcgame.utils.Vector2D;
   
   public interface IEntity
   {
      
      function getType() : String;
      
      function GetPosition() : Vector2D;
      
      function get inSeek() : Boolean;
      
      function set inSeek(param1:Boolean) : void;
      
      function Destroy() : void;
      
      function get deleted() : Boolean;
      
      function get Id() : Number;
   }
}

