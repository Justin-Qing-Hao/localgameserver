package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.Vector2D;
   
   public class GotoAoyiSkillAcNode extends ActionNode
   {
      
      protected var _ac:String;
      
      public function GotoAoyiSkillAcNode()
      {
         super();
         initActionName();
      }
      
      protected function initActionName() : void
      {
         _ac = "aoyiSkill";
      }
      
      override public function enter() : void
      {
         super.enter();
         if(input.GetCanTurnBack(_ac))
         {
            updateManDir(_ac);
         }
         toAttack();
      }
      
      protected function toAttack() : void
      {
         input.GoToAttack(_ac,null);
      }
      
      protected function updateManDir(param1:String) : void
      {
         var _loc4_:IAIUnit = null;
         var _loc3_:Vector2D = input.GetDirection();
         var _loc2_:Vector.<IAIUnit> = input.GetManInAttackRangeView(_ac);
         if(_loc2_.length == 0)
         {
            _loc2_.push(input.getHatredEntity());
         }
         if(_loc2_.length > 0)
         {
            _loc4_ = _loc2_[0];
            if(_loc4_)
            {
               if(_loc4_.gameObject.orientation == "scalex")
               {
                  if(_loc4_.GetPosition().x < input.GetPosition().x)
                  {
                     _loc3_.x = -1;
                  }
                  else if(_loc4_.GetPosition().x > input.GetPosition().x)
                  {
                     _loc3_.x = 1;
                  }
               }
               else if(_loc4_.gameObject.orientation == "rotation")
               {
                  _loc3_ = _loc4_.GetPosition().subtract(this.input.GetPosition());
               }
               input.SetDirection(_loc3_);
            }
         }
      }
   }
}

