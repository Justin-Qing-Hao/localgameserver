package modules.freeMaze.view.item
{
   public class Wall extends BasicItem
   {
      
      public function Wall()
      {
         super();
      }
      
      override protected function doIdHandler() : void
      {
         this.createItem("wall",_id);
      }
   }
}

