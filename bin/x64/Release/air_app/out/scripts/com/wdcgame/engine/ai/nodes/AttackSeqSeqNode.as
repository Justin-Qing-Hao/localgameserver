package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.behaviors.node.SequenceNode;
   
   public class AttackSeqSeqNode extends SequenceNode
   {
      
      public function AttackSeqSeqNode()
      {
         super();
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         super.childSetResult(param1,param2);
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         _loc2_ = 0;
         while(_loc2_ < _conditions.length)
         {
            if(_conditions[_loc2_].checkCondition() == false)
            {
               _loc1_ = false;
               break;
            }
            _loc2_++;
         }
         this._conditionResult = _loc1_;
         return _loc1_;
      }
      
      public function getFirstAttackRange() : Array
      {
         return null;
      }
   }
}

