package modules.freeMaze.view.item
{
   import flash.display.MovieClip;
   
   public class Snare extends BasicItem
   {
      
      public function Snare()
      {
         super();
      }
      
      override protected function doIdHandler() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         this.createItem("snare",_id);
         items = [];
         if(mainPanel.totalFrames > 1)
         {
            _loc4_ = 0;
            while(_loc4_ < mainPanel.numChildren)
            {
               _loc2_ = mainPanel.getChildAt(_loc4_) as MovieClip;
               if(_loc2_)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc2_.numChildren)
                  {
                     _loc1_ = _loc2_.getChildAt(_loc3_) as MovieClip;
                     if(_loc1_)
                     {
                        items.push(_loc1_);
                     }
                     _loc3_++;
                  }
               }
               _loc4_++;
            }
         }
         else
         {
            items.push(mainPanel);
         }
         this.createDragArea();
      }
   }
}

