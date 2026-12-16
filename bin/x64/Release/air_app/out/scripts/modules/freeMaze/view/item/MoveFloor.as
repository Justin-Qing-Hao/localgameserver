package modules.freeMaze.view.item
{
   import flash.display.MovieClip;
   
   public class MoveFloor extends BasicItem
   {
      
      public function MoveFloor()
      {
         super();
      }
      
      override protected function doIdHandler() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         this.createItem("moveFloor",_id);
         this.createDragArea();
         items = [];
         _loc2_ = 0;
         while(_loc2_ < mainPanel.numChildren)
         {
            _loc1_ = mainPanel.getChildAt(_loc2_) as MovieClip;
            if(_loc1_)
            {
               items.push(_loc1_);
            }
            _loc2_++;
         }
      }
   }
}

