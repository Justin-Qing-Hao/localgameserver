package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameData;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.Vector2D;
   
   public class XiYingEffect extends ComponentBase
   {
      
      private var _me:EntityBase;
      
      private var speed:Number;
      
      private var tarpos:Vector2D;
      
      private var v:Vector2D;
      
      private var buff:BuffVO;
      
      private var target:IAIUnit;
      
      private var _nowTime:Number = 0;
      
      private var _totalTime:Number;
      
      public function XiYingEffect(param1:IAIUnit, param2:Vector2D, param3:Number, param4:BuffVO, param5:Number = 2147483647)
      {
         super();
         this.target = param1;
         this.buff = param4;
         this.tarpos = param2;
         this.speed = param3;
         this._totalTime = param5;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _me = target as EntityBase;
         calVel();
         GameFrame.juggler.add(this);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(_nowTime >= _totalTime)
         {
            Destroy();
            return;
         }
         if(buff)
         {
            if(buff.Deleted)
            {
               Destroy();
               return;
            }
         }
         _nowTime += param1;
         super.doInAdvance(param1);
         calVel();
      }
      
      private function calVel() : void
      {
         if(v)
         {
            _me.AddOtherVelocity(v.multiply(-1));
         }
         var _loc1_:Vector2D = tarpos.subtract(_me.GetPosition());
         var _loc2_:Number = _me.GetPosition().dist(tarpos);
         _loc1_.normalize();
         if(_loc2_ < speed / GameData.FPS)
         {
            v = _loc1_.multiply(_loc2_);
         }
         else
         {
            v = _loc1_.multiply(speed);
         }
         v.x = int(v.x);
         v.y = int(v.y);
         _me.AddOtherVelocity(v);
      }
      
      public function getTargetPosition() : Vector2D
      {
         return this.tarpos;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         GameFrame.juggler.remove(this);
         if(v)
         {
            _me.AddOtherVelocity(v.multiply(-1));
         }
      }
   }
}

