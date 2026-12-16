package com.wdcgame.utils
{
   import com.wdcgame.engine.display.IDelete;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class Singleton extends EventDispatcher
   {
      
      private static var _insDict:Dictionary = new Dictionary();
      
      public function Singleton()
      {
         super();
         var _loc1_:Class = getDefinitionByName(getQualifiedClassName(this)) as Class;
         if(_insDict[_loc1_])
         {
            throw new Error("已实例化" + this);
         }
         _insDict[_loc1_] = this;
      }
      
      public static function getIns(param1:Class) : *
      {
         if(_insDict[param1] == null)
         {
            _insDict[param1] = new param1();
            return _insDict[param1];
         }
         return _insDict[param1];
      }
      
      public static function destroyIns(param1:Class) : void
      {
         if(_insDict[param1])
         {
            IDelete(_insDict[param1]).Destroy();
            delete _insDict[param1];
         }
      }
   }
}

