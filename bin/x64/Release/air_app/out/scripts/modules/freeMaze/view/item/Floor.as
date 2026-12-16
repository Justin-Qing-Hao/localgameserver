package modules.freeMaze.view.item
{
   public class Floor extends BasicItem
   {
      
      public function Floor()
      {
         super();
      }
      
      override protected function doIdHandler() : void
      {
         this.createItem("floor",_id);
      }
   }
}

