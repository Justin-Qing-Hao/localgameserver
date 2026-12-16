package com.wdcgame.engine.core
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObject;
   
   public interface IScene
   {
      
      function RemoveEntity(param1:Object) : void;
      
      function addChild(param1:DisplayObject) : DisplayObject;
      
      function addChildGameObject(param1:GameObject) : GameObject;
      
      function removeChild(param1:DisplayObject) : DisplayObject;
      
      function OnActivate(param1:Boolean) : void;
      
      function Summon(param1:SkillParam, param2:GameObject) : void;
      
      function Summon2(param1:SkillParam, param2:Vector2D, param3:int, param4:int) : void;
      
      function SummonMaster(param1:SkillParam, param2:UserVOBase, param3:GameObject) : void;
      
      function get Deleted() : Boolean;
      
      function set Deleted(param1:Boolean) : void;
      
      function GotoNexScreenByTrigger(param1:Object) : void;
   }
}

