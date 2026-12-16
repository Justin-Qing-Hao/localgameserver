package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   
   public class GotoAttackRangeAcNode extends ActionNode
   {
      
      private var ac:String;
      
      public function GotoAttackRangeAcNode(param1:String)
      {
         this.ac = param1;
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc3_:IAIUnit = input.getHatredEntity();
         if(!_loc3_ || this.input.deleted)
         {
            stop();
            return;
         }
         var _loc2_:CharEntity = this.input.gameObject.getComponent(CharEntity) as CharEntity;
         var _loc1_:Number = this.data.value[0];
         if(this.data.value.length > 1)
         {
            _loc1_ = this.data.value[0] + (this.data.value[1] - this.data.value[0]) * GameFrame.battleModelManager.getRandom("GotoAttackRangeAcNode");
         }
         if(_loc1_ == 0)
         {
            _loc1_ = 1.7976931348623157e+308;
         }
         input.GotoSeek(_loc3_ as IAIUnit,{
            "ac":ac,
            "time":_loc1_,
            "stopOut":this.data.stopOut,
            "rule":this.data.rule
         });
      }
   }
}

