package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import flash.geom.Point;
   
   public class TelePortAI extends AIBasic
   {
      
      private var parent:IAIUnit;
      
      private var offset:Point;
      
      public function TelePortAI(param1:IAIUnit, param2:IAIUnit, param3:Point, param4:Number = 2147483647)
      {
         this.offset = param3;
         this.parent = param2;
         super(param1,param4);
      }
      
      override protected function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.init();
         if(parent)
         {
            _loc2_ = Math.abs(parent.GetPosition().x - this.target.GetPosition().x);
            _loc1_ = Math.abs(parent.GetPosition().y - this.target.GetPosition().y);
            if(_loc2_ >= offset.x || _loc1_ >= offset.y)
            {
               this.target.gameObject.setPosition(parent.GetPosition().clone());
            }
         }
         destroy();
      }
   }
}

