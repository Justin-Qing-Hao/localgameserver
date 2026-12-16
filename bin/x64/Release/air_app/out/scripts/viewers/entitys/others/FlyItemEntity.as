package viewers.entitys.others
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import com.wdcgame.utils.Vector2D;
   import viewers.component.IconSprite;
   
   public class FlyItemEntity extends IconSprite
   {
      
      public function FlyItemEntity(param1:String)
      {
         super(param1);
         this.mouseChildren = this.mouseEnabled = false;
      }
      
      public function FlyTo(param1:Vector2D) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(this.x > param1.x)
         {
            _loc6_ = param1.x + (this.x - param1.x) / 2;
         }
         else
         {
            _loc6_ = this.x + (param1.x - this.x) / 2;
         }
         if(param1.y > this.y)
         {
            _loc5_ = this.y + (param1.y - this.y) / 2;
         }
         else
         {
            _loc5_ = this.y + (param1.y - this.y) / 2;
         }
         var _loc3_:Number = 2;
         var _loc2_:Vector2D = Vector2D.weak(this.x,this.y);
         var _loc4_:Vector2D = Vector2D.weak(param1.x,param1.y);
         var _loc7_:Number = _loc2_.dist(_loc4_);
         _loc3_ = _loc7_ / 200;
         TweenMax.to(this,_loc3_,{
            "bezierThrough":[{
               "x":_loc6_,
               "y":_loc5_
            },{
               "x":param1.x,
               "y":param1.y
            }],
            "ease":Cubic.easeOut,
            "onComplete":Destroy
         });
      }
   }
}

