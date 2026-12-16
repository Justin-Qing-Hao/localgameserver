package com.wdcgame.engine.ai.behaviors.node
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.ISequenceNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class SequenceNode extends CompositeNode implements ISequenceNode
   {
      
      public function SequenceNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(param1 == false)
         {
            AIDebug.Log("中间执行中断=","child=" + param2,"this=" + this);
            this.stop();
            returnResultToParent(false);
         }
         else
         {
            _childIndex = getChildIndex(param2) + 1;
            if(currentChild)
            {
               if(input.CanAI)
               {
                  executeChild(this.input);
               }
               else
               {
                  this.stop();
                  returnResultToParent(false);
               }
            }
            else
            {
               stop();
               AIDebug.Log("全部执行完成=",this,"this.complete=",this.isComplete);
               returnResultToParent(true);
            }
         }
      }
   }
}

