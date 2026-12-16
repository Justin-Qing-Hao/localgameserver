package com.wdcgame.engine.ai.behaviors.node
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class ActionNode extends BaseNode
   {
      
      public var isCanBreak:Boolean;
      
      public function ActionNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
         if(root.Ver == 2)
         {
            AIDebug.Log("execute",this);
            param1.AddEventListenerFunc(this,onHandEvent);
            if(param1.CanAI)
            {
               enter();
            }
            else
            {
               stop();
            }
         }
         else
         {
            if(root.currentActionNode)
            {
               if(root.currentActionNode == this)
               {
                  return;
               }
               if(root.currentActionNode.root2 == this.root2)
               {
                  return;
               }
            }
            if(!param1.CanAI || param1.deleted)
            {
               stop();
               return;
            }
            root.nextAI = this;
            AIDebug.Log("root.nextAI",this);
            param1.ClearCurrentAI();
            root2.isDoAction = true;
            root.currentActionNode = this;
            param1.AddEventListenerFunc(this,onHandEvent);
            if(param1.CanAI)
            {
               enter();
            }
            else
            {
               stop();
            }
         }
      }
      
      override public function enter() : void
      {
         super.enter();
         AIDebug.Log("enter: " + nodeName);
         if(root.Ver == 2)
         {
            _input.ClearCurrentAI();
            super.enter();
            root.currentActionNode = this;
         }
      }
      
      public function DoSomthing() : void
      {
      }
      
      protected function onHandEvent(param1:Boolean) : void
      {
         if(root.Ver == 2)
         {
            if(param1)
            {
               exit();
            }
            else
            {
               stop();
            }
         }
         else
         {
            stop();
         }
      }
      
      override public function stop() : void
      {
         AIDebug.Log("stop---",this);
         super.stop();
         if(root.Ver == 2)
         {
            input.RemoveEventListenerFunc(this,onHandEvent);
            returnResultToParent(false);
         }
         else
         {
            input.RemoveEventListenerFunc(this,onHandEvent);
            root.currentActionNode = null;
            AIDebug.Log("root.nextAI.root2=" + root.nextAI.root2,this.root2);
            if(root.nextAI.root2 == this.root2)
            {
               returnResultToParent(true);
            }
            else
            {
               returnResultToParent(false);
            }
         }
      }
      
      override public function exit() : void
      {
         super.exit();
         if(root.Ver == 2)
         {
            input.RemoveEventListenerFunc(this,onHandEvent);
            returnResultToParent(true);
         }
      }
   }
}

