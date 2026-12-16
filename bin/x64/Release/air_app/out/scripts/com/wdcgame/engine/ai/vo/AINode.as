package com.wdcgame.engine.ai.vo
{
   public class AINode
   {
      
      public var id:int;
      
      public var ver:int = 0;
      
      public var rand:Array;
      
      public var parent:AINode;
      
      public var children:Array;
      
      public function AINode()
      {
         super();
      }
   }
}

