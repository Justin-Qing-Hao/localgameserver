package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.behaviors.node.SelectorNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.Random;
   
   public class RandChildSelNode extends SelectorNode
   {
      
      public function RandChildSelNode()
      {
         super();
      }
      
      override protected function executeChild(param1:IAIUnit) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Number = GameFrame.battleModelManager.getRandom("RandChildSelNode");
         _childIndex = _loc2_ * _childNodes.length;
         if(this.ainode.rand && this.ainode.rand.length > 1)
         {
            _loc3_ = this.ainode.rand;
            _childIndex = Random.getArrayRand(_loc3_,_loc2_);
         }
         super.executeChild(param1);
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         this.stop();
         returnResultToParent(false);
      }
   }
}

