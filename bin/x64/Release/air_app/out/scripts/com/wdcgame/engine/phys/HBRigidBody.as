package com.wdcgame.engine.phys
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   
   public class HBRigidBody extends RigidBody
   {
      
      private var manRes:ManResourceVO;
      
      private var hb:Vector.<ABRectConfigVO>;
      
      private var char:Animator;
      
      private var bodyRec:Rectangle;
      
      private var _offset:Vector2D;
      
      public function HBRigidBody(param1:String, param2:Vector2D, param3:GameObject, param4:ManResourceVO, param5:Rectangle)
      {
         super(param1,param2);
         this.bodyRec = param5;
         this.manRes = param4;
         this._offset = new Vector2D();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Rectangle = null;
         var _loc3_:int = 0;
         if(this.hb)
         {
            _loc3_ = 0;
            _loc3_ = char.currentFrame;
            if(_loc3_ >= this.hb.length)
            {
               _loc3_ = this.hb.length - 1;
            }
            _loc4_ = this.hb[_loc3_].rec.clone();
            if(_loc4_.height == 0)
            {
               _loc4_.height = 1;
            }
            if(this.gameObject.DirectionX == -1)
            {
               _loc4_.x = -_loc4_.right;
            }
            if(_loc4_.width == 1)
            {
               _loc4_.width = 1;
               _loc4_.x = -99999;
            }
         }
         else if(bodyRec)
         {
            if(bodyRec.x != 0 && this.gameObject.DirectionX == -1)
            {
               _loc4_ = bodyRec.clone();
               _loc4_.x = -_loc4_.right;
               _loc4_.width = bodyRec.width;
            }
            else
            {
               _loc4_ = bodyRec;
            }
         }
         else
         {
            _loc4_ = null;
         }
         var _loc2_:Vector2D = this.gameObject.Position;
         if(this._offset.length > 0)
         {
            _loc2_ = _loc2_.add(this._offset);
         }
         this.position = _loc2_;
         if(_loc4_)
         {
            this.setSize(_loc4_);
         }
      }
      
      public function Play(param1:Animator, param2:Vector.<ABRectConfigVO>) : void
      {
         this.char = param1;
         this.hb = param2;
      }
      
      public function setOffset(param1:int, param2:int) : void
      {
         this._offset.setXY(param1,param2);
      }
      
      public function setBodyRec(param1:Rectangle) : void
      {
         this.bodyRec = param1;
         this.doInAdvance(0);
      }
   }
}

