package com.wdcgame.engine.ai.behaviors.node
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.ISelectorNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class SelectorNode extends CompositeNode implements ISelectorNode
   {
      
      public function SelectorNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(param1 == true)
         {
            stop();
            returnResultToParent(true);
         }
         else
         {
            _childIndex = getChildIndex(param2) + 1;
            if(currentChild)
            {
               if(this.input.CanAI)
               {
                  executeChild(this.input);
               }
               else
               {
                  stop();
                  returnResultToParent(true);
               }
            }
            else
            {
               stop();
               trace("selOver=",this,"this.complete",this.isComplete);
               returnResultToParent(true);
            }
         }
      }
   }
}

