package modules.utils
{
   import modules.basic.BasicViewNumPageArrow;
   import org.moon.event.MoonEvent;
   
   public class NumPageArrow extends BasicViewNumPageArrow
   {
      
      public function NumPageArrow()
      {
         super();
      }
      
      public function hideStartEndBtn() : void
      {
         btnStart.buttonmc.visible = false;
         btnEnd.buttonmc.visible = false;
      }
      
      override public function createMcNumberBar(param1:Number, param2:Number) : void
      {
         super.createMcNumberBar(param1,param2);
         mcNumberBar.reset();
      }
      
      public function set totalPage(param1:int) : void
      {
         mcNumberBar.totalPage = param1;
      }
      
      public function get totalPage() : int
      {
         return mcNumberBar.totalPage;
      }
      
      override protected function onChangePage(param1:MoonEvent) : void
      {
         super.onChangePage(param1);
         this.newDispatchEvent("change",recordPage);
      }
   }
}

