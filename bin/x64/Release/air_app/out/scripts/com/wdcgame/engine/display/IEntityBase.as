package com.wdcgame.engine.display
{
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   
   public interface IEntityBase
   {
      
      function Debug() : void;
      
      function set Position(param1:Vector2D) : void;
      
      function get Position() : Vector2D;
      
      function get userVo() : UserVOBase;
      
      function Destroy() : void;
      
      function get isDie() : Boolean;
      
      function get Display() : Sprite;
      
      function get Id() : Number;
      
      function handHurt(param1:Object) : void;
      
      function OnSensorEnter(param1:Object, param2:Object) : void;
      
      function OnSensorExit(param1:Object, param2:Object) : void;
      
      function OnCollisionEnter(param1:Object, param2:Object) : void;
      
      function OnCollisionExit(param1:Object, param2:Object) : void;
      
      function handBulletHit(param1:Object, param2:Object) : void;
      
      function handOnMan(param1:Object, param2:Object) : void;
      
      function handExitMan(param1:Object, param2:Object) : void;
      
      function handOnWall(param1:Object, param2:Object) : void;
      
      function handExitWall(param1:Object, param2:Object) : void;
   }
}

