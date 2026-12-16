package modules.gameHighJump.view
{
   import models.vo.module.ClimbHighItemVo;
   import modules.abasicGame.BasicMinItem;
   
   public class MinItem extends BasicMinItem
   {
      
      public function MinItem()
      {
         super();
      }
      
      override public function onLoop() : void
      {
         var _loc1_:int = 0;
         if(itemVo)
         {
            _loc1_ = itemVo.speed;
            if(_loc1_ != 0)
            {
               this.x += _loc1_ * sign;
               if(this.x <= 150 || this.x + this.width >= 800)
               {
                  sign *= -1;
                  this.x = this.x <= 150 ? 150 : 800 - this.width;
                  if(itemVo.id == 8)
                  {
                     this.scaleX = sign;
                  }
               }
            }
         }
      }
      
      public function get jumpHigh() : Number
      {
         return ClimbHighItemVo(data).jumpHigh;
      }
   }
}

