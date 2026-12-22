package org.moon.sun
{
   public class McMoreButton extends McTabButton
   {
      
      public function McMoreButton()
      {
         super();
      }
      
      public function gotoBtn(param1:int) : void
      {
         var _loc2_:int = param1 * 3 + 1;
         this.gotoStop(_loc2_);
         this.currentPage = param1;
         this.isButtonModel = true;
         this.removeEvent();
         this.addEvent();
      }
      
      override public function set currentStatc(param1:String) : void
      {
         _currentStatc = param1;
         if(param1 == "button-up")
         {
            currentFrame = 1 + _currentPage * 3;
         }
         else if(param1 == "button-over")
         {
            if(isGray == false)
            {
               currentFrame = 2 + _currentPage * 3;
            }
         }
         else if(param1 == "button-down")
         {
            if(isGray == false)
            {
               currentFrame = 3 + _currentPage * 3;
            }
         }
      }
   }
}

