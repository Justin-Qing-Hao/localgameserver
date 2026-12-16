package com.wdcgame.engine.ai.behaviors.interfaceclass
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public interface INode
   {
      
      function enter() : void;
      
      function execute(param1:IAIUnit) : void;
      
      function stop() : void;
      
      function exit() : void;
      
      function set next(param1:INode) : void;
      
      function get next() : INode;
      
      function set parent(param1:ICompositeNode) : void;
      
      function get parent() : ICompositeNode;
      
      function set nodeName(param1:String) : void;
      
      function get nodeName() : String;
      
      function set priority(param1:int) : void;
      
      function get priority() : int;
      
      function get isComplete() : Boolean;
      
      function returnResultToParent(param1:Boolean) : void;
      
      function checkCondition() : Boolean;
      
      function set isDoAction(param1:Boolean) : void;
      
      function get isDoAction() : Boolean;
      
      function set isRunning(param1:Boolean) : void;
      
      function get isRunning() : Boolean;
   }
}

