package com.wdcgame.engine.actions.man
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   
   public interface IBuff
   {
      
      function get userVo() : UserVOBase;
      
      function get Id() : Number;
      
      function addBuffVo(param1:BuffVO) : void;
      
      function updateBuffVo(param1:BuffVO) : void;
      
      function updateBuffVoNoEffect(param1:BuffVO) : void;
      
      function updateStackBuff(param1:BuffVO) : void;
      
      function delBuffVo(param1:BuffVO) : void;
      
      function isMianYi() : Boolean;
      
      function get isDie() : Boolean;
      
      function get gameObject() : GameObject;
      
      function getBuffAddedTimes(param1:Number, param2:Number) : Number;
      
      function setBuffAddedTimes(param1:Number, param2:Number) : void;
   }
}

