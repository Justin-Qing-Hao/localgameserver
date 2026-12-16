package com.wdcgame.engine.ai
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.INode;
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.behaviors.node.BaseNode;
   import com.wdcgame.engine.ai.behaviors.node.CompositeNode;
   import com.wdcgame.engine.ai.nodes.*;
   import com.wdcgame.engine.ai.vo.AINode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   
   public class AITree extends CompositeNode
   {
      
      public static const stepTime:Number = 1;
      
      private var target:IAIUnit;
      
      private var _aiDelayTime:Number = 0;
      
      private var _currNode:INode;
      
      private var _prevActionNode:ActionNode;
      
      private var _noCanAITime:Number = 0;
      
      private var _lastchild:INode;
      
      private var _lastTime:Number = 0;
      
      public var aiId:int;
      
      public function AITree(param1:IAIUnit)
      {
         RandChildSelNode;
         PatrolSeqNode;
         GotoPatrolAcNode;
         GotoSkill1AcNode;
         GetNoAttackingConNode;
         GetCanSkillConNode;
         GetCanSkillByYunXuanConNode;
         GetOnGroundConNode;
         GotoWaitAcNode;
         GotoWaitAcNode;
         GotoFollowAcNode;
         GotoFollowFlyAcNode;
         GetTelePortConNode;
         GotoWalkAcNode;
         GotoWalkBackAcNode;
         GotoWalkBackHitWallAcNode;
         GotoWalkByPathNoBackAcNode;
         SeekSeqNode;
         GetInSeekRangeConNode;
         GetHasThreatConNode;
         GotoSeekAcNode;
         AttackSeqSeqNode;
         GotoAttack1RangeAcNode;
         GotoAttack2RangeAcNode;
         GotoAttack3RangeAcNode;
         GotoAttack4RangeAcNode;
         GotoAttack5RangeAcNode;
         GotoSkill1RangeAcNode;
         GotoSkill2RangeAcNode;
         GotoSkill3RangeAcNode;
         GotoSkill4RangeAcNode;
         GotoSkill5RangeAcNode;
         GotoJumpAcNode;
         GotoSkill5RangeAcNode;
         GotoSkill6RangeAcNode;
         GotoSkill7RangeAcNode;
         GotoSkill8RangeAcNode;
         GotoAttack1AcNode;
         GotoAttack2AcNode;
         GotoAttack3AcNode;
         GotoAttack4AcNode;
         GotoAttack5AcNode;
         GotoSkill1AcNode;
         GotoSkill2AcNode;
         GotoSkill3AcNode;
         GotoSkill4AcNode;
         GotoSkill5AcNode;
         GotoSkill6AcNode;
         GotoSkill7AcNode;
         GotoSkill8AcNode;
         GotoSkill9AcNode;
         GotoSkillXp1AcNode;
         GotoSkillXp2AcNode;
         GotoUseMagicWeaponAcNode;
         GetHasSkill;
         GetHasSkill1ConNode;
         GetHasSkill2ConNode;
         GetHasSkill3ConNode;
         GetHasSkill4ConNode;
         GetHasSkill5ConNode;
         GetIsTransformingConNode;
         FleeSeqNode;
         GotoAwayAcNode;
         GetHurtingConNode;
         GetNoInAttack1RangeConNode;
         GetNoInAttack2RangeConNode;
         GetNoInAttack3RangeConNode;
         GetNoInAttack4RangeConNode;
         GetNoInAttack5RangeConNode;
         GetNoManOnViewConNode;
         GetManOnViewConNode;
         GetNoThreatConNode;
         GetNoHurtingConNode;
         GotoXp1RangeAcNode;
         GotoXp2RangeAcNode;
         GetInAttackRangeConNode;
         GetInAttack1RangeConNode;
         GetInAttack2RangeConNode;
         GetInAttack3RangeConNode;
         GetInAttack4RangeConNode;
         GetInAttack5RangeConNode;
         GetInSkill1RangeConNode;
         GetInSkill2RangeConNode;
         GetInSkill3RangeConNode;
         GetInSkill4RangeConNode;
         GetInSkill5RangeConNode;
         GetInSkill6RangeConNode;
         GetInSkill7RangeConNode;
         GetInSkill8RangeConNode;
         GetInSkill9RangeConNode;
         GetInSkill10RangeConNode;
         GetInSkill11RangeConNode;
         GetInSkill12RangeConNode;
         GetXpFullConNode;
         GetInXp1RangeConNode;
         GetInXp2RangeConNode;
         GetInMagicWeaponRangeConNode;
         GetInMagicWeaponRangeConNode;
         GotoMagicWeaponRangeAcNode;
         GetNoEnemyOnViewConNode;
         GetEnemyOnViewConNode;
         GetNoInSkill4RangeConNode;
         GetCanUseAIConNode;
         GetHpConNode;
         GetAttCDConNode;
         GetAttCD2ConNode;
         GetAttCD3ConNode;
         GetSkill1CDConNode;
         GetSkill2CDConNode;
         GetSkill3CDConNode;
         GetSkill4CDConNode;
         GetSkill5CDConNode;
         GetSkillCDConNode;
         GetNoGoToSkillRangeConNode;
         GetPowerFullConNode;
         GetPowerEmptyConNode;
         GotoStopAcNode;
         GetNoAwayConNode;
         GetNoWalkBackConNode;
         GetProbabilityConNode;
         GotoNextWithHurtConNode;
         GetInJumpAttackRangeConNode;
         GotoJumpAttackAcNode;
         GotoJumpAttackRangeAcNode;
         GetInRunAttackRangeConNode;
         GotoRunAttackAcNode;
         GotoRunAttackRangeAcNode;
         GotoDirectionAcNode;
         GetNoWaitConNode;
         GetFollowHpConNode;
         GotoAoyiSkillAcNode;
         GotoAoyiSkillRangeAcNode;
         GetAoyiSkillCDConNode;
         GetInAoyiSkillRangeConNode;
         GetHasAoyiSkillConNode;
         GotoJumpDownAcNode;
         GetChildNumConNode;
         GotoSkill10AcNode;
         GotoSkill11AcNode;
         GotoSkill12AcNode;
         GotoSkill10RangeAcNode;
         GotoSkill11RangeAcNode;
         GotoSkill12RangeAcNode;
         super();
         this.input = param1;
         this.target = param1;
         this.root = this;
      }
      
      public static function isVer2(param1:AINode) : Boolean
      {
         return param1.ver == 2;
      }
      
      override public function addNode(param1:INode) : void
      {
         super.addNode(param1);
      }
      
      public function Reset() : void
      {
         _childNodes.reverse();
      }
      
      private function fortFunc(param1:BaseNode, param2:BaseNode) : int
      {
         if(param1.priority > param2.priority)
         {
            return -1;
         }
         if(param1.priority < param2.priority)
         {
            return 1;
         }
         return 0;
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         var _loc2_:INode = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         _loc3_ = 0;
         if(input.CanAI == false)
         {
            return;
         }
         if(Ver == 2)
         {
            if(currentActionNode)
            {
               if(currentActionNode.parent.isCanBreak == false && INode(currentActionNode.parent).isRunning)
               {
                  return;
               }
               if(INode(currentActionNode.parent).isRunning == false)
               {
                  currentActionNode = null;
               }
            }
            _prevActionNode = currentActionNode;
            _loc3_ = 0;
            while(_loc3_ < childNodes.length)
            {
               _loc2_ = _childNodes[_loc3_];
               if(currentActionNode)
               {
                  if(_loc2_ == currentActionNode.root2)
                  {
                     AIDebug.Log("child==currentActionNode.root2 : ");
                     break;
                  }
               }
               _loc2_.execute(target);
               if(currentActionNode && currentActionNode != _prevActionNode)
               {
                  AIDebug.Log(_prevActionNode + "被" + currentActionNode + "打断");
                  if(_prevActionNode)
                  {
                     _prevActionNode = null;
                  }
                  break;
               }
               _loc3_++;
            }
         }
         else if(this.aiId == 10155)
         {
            _loc3_ = 0;
            while(_loc3_ < childNodes.length)
            {
               if(childNodes[_loc3_].isDoAction)
               {
                  _lastchild = childNodes[_loc3_];
               }
               if(childNodes[_loc3_].isDoAction)
               {
                  if(_lastchild == childNodes[_loc3_])
                  {
                     _lastTime += 1;
                     if(_lastTime >= 10)
                     {
                        _lastchild.isDoAction = false;
                        _lastTime = 0;
                     }
                  }
                  else
                  {
                     _lastTime = 0;
                  }
                  break;
               }
               _childNodes[_loc3_].execute(target);
               if(childNodes[_loc3_].isDoAction)
               {
                  break;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < childNodes.length)
            {
               if(childNodes[_loc3_].isDoAction)
               {
                  _lastchild = childNodes[_loc3_];
               }
               _childNodes[_loc3_].execute(target);
               if(childNodes[_loc3_].isDoAction)
               {
                  if(_lastchild == childNodes[_loc3_])
                  {
                     _lastTime += 0.03;
                     if(_lastTime >= 10)
                     {
                        _lastchild.isDoAction = false;
                        _lastTime = 0;
                     }
                  }
                  else
                  {
                     _lastTime = 0;
                  }
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(Ver == 2)
         {
            AIDebug.Log("AITree","childSetResult : " + param1,param2);
            if(param1)
            {
               this.currentActionNode = null;
            }
         }
      }
      
      public function setGetCDConNode(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:CompositeNode = null;
         _loc3_ = 0;
         while(_loc3_ < this.childNodes.length)
         {
            _loc2_ = CompositeNode(this.childNodes[_loc3_]);
            this.tt(_loc2_,param1);
            _loc3_++;
         }
      }
      
      private function tt(param1:CompositeNode, param2:Number) : void
      {
         var _loc3_:int = 0;
         if(param1.childNodes && param1.childNodes.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.childNodes.length)
            {
               if(param1.childNodes[_loc3_] is CompositeNode)
               {
                  this.tt(param1.childNodes[_loc3_],param2);
               }
               else if(param1.childNodes[_loc3_] is GetAttCDConNode)
               {
                  GetAttCDConNode(param1.childNodes[_loc3_]).cd = GameFrame.time;
               }
               _loc3_++;
            }
         }
         else if(param1 is GetAttCDConNode)
         {
            GetAttCDConNode(param1).cd = GameFrame.time;
         }
      }
   }
}

