package com.wdcgame.engine.ai.behaviors.node
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.ICompositeNode;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.vo.AINode;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class BaseNode implements INode
   {
      
      public var nextAI:ActionNode;
      
      protected var _parent:ICompositeNode;
      
      protected var _running:Boolean;
      
      protected var _nodeName:String;
      
      protected var _input:IAIUnit;
      
      protected var _isComplete:Boolean;
      
      private var _currentActionNode:ActionNode;
      
      private var _root:BaseNode;
      
      private var _data:BehaviorConfigVO;
      
      private var _isDoAction:Boolean;
      
      private var _priority:int = 0;
      
      private var _ainode:AINode;
      
      public var Ver:int = 0;
      
      public function BaseNode()
      {
         super();
      }
      
      public function get ainode() : AINode
      {
         return _ainode;
      }
      
      public function set ainode(param1:AINode) : void
      {
         _ainode = param1;
      }
      
      public function get data() : BehaviorConfigVO
      {
         return _data;
      }
      
      public function set data(param1:BehaviorConfigVO) : void
      {
         _data = param1;
      }
      
      public function set input(param1:IAIUnit) : void
      {
         _input = param1;
      }
      
      public function get input() : IAIUnit
      {
         return _input;
      }
      
      public function get isDoAction() : Boolean
      {
         return _isDoAction;
      }
      
      public function set isDoAction(param1:Boolean) : void
      {
         _isDoAction = param1;
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      public function get running() : Boolean
      {
         return _running;
      }
      
      public function enter() : void
      {
         _running = false;
         _isComplete = false;
      }
      
      public function execute(param1:IAIUnit) : void
      {
         if(!_input)
         {
            this._input = param1;
         }
         _running = true;
      }
      
      public function set priority(param1:int) : void
      {
         _priority = param1;
      }
      
      public function get priority() : int
      {
         return _priority;
      }
      
      public function stop() : void
      {
         _isComplete = true;
         _isDoAction = false;
         _running = false;
      }
      
      public function exit() : void
      {
         _running = false;
         _isComplete = true;
      }
      
      public function returnResultToParent(param1:Boolean) : void
      {
         if(_parent)
         {
            _parent.childSetResult(param1,this);
         }
      }
      
      public function set nodeName(param1:String) : void
      {
         _nodeName = param1;
      }
      
      public function get nodeName() : String
      {
         return _nodeName;
      }
      
      public function set parent(param1:ICompositeNode) : void
      {
         _parent = param1;
      }
      
      public function get parent() : ICompositeNode
      {
         return _parent;
      }
      
      public function get currentActionNode() : ActionNode
      {
         return _currentActionNode;
      }
      
      public function set currentActionNode(param1:ActionNode) : void
      {
         if(param1 == _currentActionNode)
         {
            return;
         }
         _currentActionNode = param1;
      }
      
      public function toString() : String
      {
         return this.nodeName;
      }
      
      public function set root(param1:BaseNode) : void
      {
         _root = param1;
      }
      
      public function get root() : BaseNode
      {
         return _root;
      }
      
      public function get root2() : BaseNode
      {
         var _loc1_:BaseNode = this.parent as BaseNode;
         while(_loc1_)
         {
            if(_loc1_.parent == root)
            {
               return _loc1_;
            }
            _loc1_ = _loc1_.parent as BaseNode;
         }
         return null;
      }
      
      public function setRunning(param1:Boolean) : void
      {
         this._running = true;
      }
      
      public function checkCondition() : Boolean
      {
         return true;
      }
      
      public function set next(param1:INode) : void
      {
      }
      
      public function get next() : INode
      {
         return null;
      }
      
      public function set isRunning(param1:Boolean) : void
      {
         _running = param1;
      }
      
      public function get isRunning() : Boolean
      {
         return _running;
      }
   }
}

