package modules.basic
{
   import com.ywxgame.face.IData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class BasicViewNumPageArrowNoText extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var mcNumberBar:McNumberBar;
      
      protected var vos:Array;
      
      public function BasicViewNumPageArrowNoText()
      {
         super();
      }
      
      protected function setVosData(param1:Array) : void
      {
         this.vos = param1 || [];
         this.total = this.vos.length;
      }
      
      protected function createMcNumberBar() : void
      {
         if(!mcNumberBar)
         {
            mcNumberBar = new McNumberBar();
            mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
            mcNumberBar.addTextItem(new TextField());
            mcNumberBar.newAddEventListener("change",onChangePage);
         }
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         mcNumberBar.totalPage = Math.ceil(total / onePageNum);
         mcNumberBar.updatePage();
      }
      
      protected function get numMc() : MovieClip
      {
         return mainPanel["numMc"] || mainPanel;
      }
      
      public function showHideArrow() : void
      {
         if(total > 0)
         {
            numMc["btn_remove"].visible = true;
            numMc["btn_add"].visible = true;
         }
         else
         {
            numMc["btn_remove"].visible = false;
            numMc["btn_add"].visible = false;
         }
      }
      
      public function showHideByType(param1:Boolean) : void
      {
         numMc["btn_remove"].visible = param1;
         numMc["btn_add"].visible = param1;
      }
      
      public function get hasArrowBtn() : Boolean
      {
         return !!numMc["btn_remove"];
      }
      
      protected function onChangePage(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      override public function setCurrPage(param1:int) : void
      {
         mcNumberBar.setCurrentPageAndUpdatePage(param1);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:IData = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               Sprite(_loc2_).visible = true;
               _loc2_.setData(vos[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

