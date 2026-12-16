package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.Vector2D;
   
   public class FollowPathAI extends WalkAI
   {
      
      private var path:Vector.<Vector2D>;
      
      private var perF:Number;
      
      private var _nowFrame:Number = 0;
      
      public function FollowPathAI(param1:IAIUnit, param2:Vector.<Vector2D>, param3:Number = 2147483647)
      {
         this.path = param2;
         super(param1,param3);
      }
      
      override protected function initWalkDir() : void
      {
         var _loc6_:int = 0;
         var _loc3_:Vector2D = null;
         super.initWalkDir();
         if(isNaN(perF))
         {
            perF = this.target.GetWalkSpeed() / GameFrame.FPS;
         }
         _nowFrame += perF;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.path.length)
         {
            _loc3_ = this.path[_loc6_ + 1].subtract(this.path[_loc6_]);
            _loc5_ += _loc3_.length;
            if(_loc5_ >= _nowFrame)
            {
               _loc1_ = _loc6_ + 1;
               break;
            }
            _loc6_++;
         }
         var _loc2_:Vector2D = this.target.GetPosition().clone();
         var _loc4_:Vector2D = new Vector2D(_loc2_.x + this.path[_loc1_].x,_loc2_.y + this.path[_loc1_].y);
         _walkDir = _loc3_.normalize();
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         initWalkDir();
         toWalk();
      }
   }
}

