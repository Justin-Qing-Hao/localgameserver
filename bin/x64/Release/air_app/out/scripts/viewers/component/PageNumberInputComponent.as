package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.text.TextField;
   
   public class PageNumberInputComponent extends Sprite
   {
      
      private var btn_page_bg:DisplayObject;
      
      private var sx:int = 0;
      
      private var gap:int = 2;
      
      private var _currPage:int;
      
      private var _nextBtn:MovieButton;
      
      private var _prevBtn:MovieButton;
      
      private var total:int;
      
      private var _currSelectBtn:MovieButton;
      
      private var perPageTotal:int;
      
      private var _btnSx:int;
      
      private var _input:TextField;
      
      public function PageNumberInputComponent(param1:int, param2:int)
      {
         super();
         this.perPageTotal = param2;
         this.total = param1;
         SimpleTextLog.getIns().log2("total=" + param1);
         SimpleTextLog.getIns().log2("perPageTotal=" + param2);
         var _loc3_:int = param2;
         if(param1 < param2)
         {
            _loc3_ = param1;
         }
         _currPage = 1;
         selectPage(this._currPage);
      }
      
      public function createMovieButton(param1:*, param2:*, param3:TextField, param4:TextField, param5:*) : Array
      {
         var _loc6_:MovieButton = new MovieButton(new param1(),this.onPrevClick,true);
         _loc6_.enabled = true;
         _loc6_.mc.buttonMode = true;
         addChild(_loc6_.mc);
         _prevBtn = _loc6_;
         _loc6_ = new MovieButton(new param2(),this.onNextClick,true);
         _loc6_.enabled = true;
         _loc6_.mc.buttonMode = true;
         addChild(_loc6_.mc);
         _nextBtn = _loc6_;
         checkBtn();
         this._input = param3;
         param3.addEventListener("change",this.onTextChange);
         param3.addEventListener("focusOut",this.onFocusOut);
         return [_prevBtn,_nextBtn];
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         if(_input.text == "")
         {
            _input.text = "" + this._currPage;
         }
      }
      
      protected function onTextChange(param1:Event) : void
      {
         var _loc2_:TextField = param1.currentTarget as TextField;
         trace(_loc2_.text);
      }
      
      public function get currPage() : int
      {
         return _currPage;
      }
      
      private function selectPage(param1:int) : void
      {
         dispatchEvent(new Event("select"));
      }
      
      private function enBtn(param1:MovieButton, param2:Boolean) : void
      {
         if(!param1)
         {
            return;
         }
         param1.enabled = param2;
         param1.mc.filters = param2 ? null : [Filter.grayFilter];
      }
      
      private function checkBtn() : void
      {
         enBtn(_prevBtn,true);
         enBtn(_nextBtn,true);
         if(_currPage <= 1)
         {
            enBtn(_prevBtn,false);
         }
         if(_currPage >= total)
         {
            enBtn(_nextBtn,false);
         }
      }
      
      private function onNumberClick(param1:*) : void
      {
         this._currPage = param1;
         this.refreshBtns();
      }
      
      protected function onNextClick(param1:*) : void
      {
         _currPage = _currPage + 1;
         refreshBtns();
      }
      
      protected function onPrevClick(param1:*) : void
      {
         _currPage = _currPage - 1;
         refreshBtns();
      }
      
      private function refreshBtns() : void
      {
         SimpleTextLog.getIns().log2("this._currPage",this._currPage);
         checkBtn();
         selectPage(_currPage);
         _input.text = "" + this._currPage;
      }
      
      protected function onFirstClick(param1:*) : void
      {
         _currPage = 1;
         this.refreshBtns();
      }
      
      protected function onLastClick(param1:*) : void
      {
         _currPage = total;
         this.refreshBtns();
      }
      
      public function destroy() : void
      {
         if(_nextBtn)
         {
            _nextBtn.Destroy();
         }
         if(_prevBtn)
         {
            _prevBtn.Destroy();
         }
         if(_input)
         {
            _input.removeEventListener("change",this.onTextChange);
            _input.removeEventListener("focusOut",this.onFocusOut);
         }
      }
   }
}

