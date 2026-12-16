package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import org.moon.TextManager;
   
   public class PageNumberComponent extends Sprite
   {
      
      private var btn_page_bg:DisplayObject;
      
      private var numberClass:Class;
      
      private var sx:int = 0;
      
      private var gap:int = 2;
      
      private var _currPage:int;
      
      private var _nextBtn:MovieButton;
      
      private var _lastBtn:MovieButton;
      
      private var _firstBtn:MovieButton;
      
      private var _prevBtn:MovieButton;
      
      private var total:int;
      
      private var _btns:Array = [];
      
      private var _currSelectBtn:MovieButton;
      
      private var perPageTotal:int;
      
      private var _btnSx:int;
      
      private var half:int;
      
      public function PageNumberComponent(param1:int, param2:int, param3:Class, param4:Class, param5:Class, param6:Class, param7:Class)
      {
         var _loc8_:MovieButton = null;
         super();
         this.perPageTotal = param2;
         this.half = this.perPageTotal / 2;
         this.total = param1;
         SimpleTextLog.getIns().log2("total=" + param1);
         SimpleTextLog.getIns().log2("half=" + half);
         SimpleTextLog.getIns().log2("perPageTotal=" + param2);
         var _loc9_:int = param2;
         if(param1 < param2)
         {
            _loc9_ = param1;
         }
         this.numberClass = param7;
         if(param1 > param2)
         {
            this.btn_page_bg = btn_page_bg;
            _loc8_ = new MovieButton(new param5(),this.onFirstClick,true);
            _loc8_.enabled = true;
            _loc8_.mc.buttonMode = true;
            addChild(_loc8_.mc);
            _loc8_.mc.x = sx;
            sx = _loc8_.mc.width + gap;
            _firstBtn = _loc8_;
            _loc8_ = new MovieButton(new param4(),this.onPrevClick,true);
            _loc8_.enabled = true;
            _loc8_.mc.buttonMode = true;
            addChild(_loc8_.mc);
            _loc8_.mc.x = sx;
            sx += _loc8_.mc.width + gap;
            _prevBtn = _loc8_;
         }
         _btnSx = sx;
         showPage(1,_loc9_);
         if(param1 > param2)
         {
            _loc8_ = new MovieButton(new param3(),this.onNextClick,true);
            _loc8_.enabled = true;
            _loc8_.mc.buttonMode = true;
            addChild(_loc8_.mc);
            _loc8_.mc.x = sx;
            sx += _loc8_.mc.width + gap;
            _nextBtn = _loc8_;
            _loc8_ = new MovieButton(new param6(),this.onLastClick,true);
            _loc8_.enabled = true;
            _loc8_.mc.buttonMode = true;
            addChild(_loc8_.mc);
            _loc8_.mc.x = sx;
            sx += _loc8_.mc.width + gap;
            _lastBtn = _loc8_;
         }
         _currPage = 1;
         checkBtn();
         selectPage(this._currPage);
      }
      
      public function get currPage() : int
      {
         return _currPage;
      }
      
      private function selectPage(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieButton = null;
         if(_currSelectBtn && !_currSelectBtn.deleted)
         {
            _currSelectBtn.enabled = true;
            _currSelectBtn.mc.gotoAndStop(1);
            _currSelectBtn = null;
         }
         _loc3_ = 0;
         while(_loc3_ < _btns.length)
         {
            _loc2_ = _btns[_loc3_];
            if(_loc2_.data == param1)
            {
               _loc2_.enabled = false;
               _loc2_.mc.gotoAndStop(3);
               _currSelectBtn = _loc2_;
               break;
            }
            _loc3_++;
         }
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
         enBtn(_firstBtn,true);
         enBtn(_nextBtn,true);
         enBtn(_lastBtn,true);
         if(_currPage - half <= 1)
         {
            enBtn(_firstBtn,false);
         }
         if(_currPage <= 1)
         {
            enBtn(_prevBtn,false);
         }
         if(_currPage >= total)
         {
            enBtn(_nextBtn,false);
         }
         if(_currPage + half >= total)
         {
            enBtn(_lastBtn,false);
         }
      }
      
      private function showPage(param1:int, param2:int) : void
      {
         var _loc5_:MovieButton = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:TextField = null;
         sx = _btnSx;
         if(_btns)
         {
            _loc6_ = 0;
            while(_loc6_ < _btns.length)
            {
               _loc5_ = _btns[_loc6_];
               _loc5_.Destroy();
               _loc6_++;
            }
            _btns.length = 0;
         }
         _loc7_ = param1;
         while(_loc7_ <= param2)
         {
            _loc3_ = new numberClass();
            _loc5_ = new MovieButton(_loc3_,this.onNumberClick,true);
            _loc5_.mc.buttonMode = true;
            addChild(_loc3_);
            _loc5_.enabled = true;
            _loc5_.data = _loc7_;
            _loc4_ = TextManager.createTextField(0,2,42,20,"center",16,6233605);
            _loc4_.name = "label";
            _loc4_.text = _loc7_ + "";
            _loc3_.addChild(_loc4_);
            _loc3_.x = sx;
            _loc3_.y = 3;
            sx += _loc3_.width + 1;
            _btns.push(_loc5_);
            _loc7_++;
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
         var _loc2_:int = _currPage - half;
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         var _loc1_:int = _loc2_ + perPageTotal - 1;
         if(_loc1_ > total)
         {
            _loc1_ = total;
         }
         if(total > perPageTotal)
         {
            while(_loc1_ - _loc2_ + 1 < perPageTotal)
            {
               _loc2_--;
            }
         }
         else
         {
            _loc2_ = 1;
         }
         showPage(_loc2_,_loc1_);
         checkBtn();
         selectPage(_currPage);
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
         if(_firstBtn)
         {
            _firstBtn.Destroy();
         }
         if(_lastBtn)
         {
            _lastBtn.Destroy();
         }
         if(_nextBtn)
         {
            _nextBtn.Destroy();
         }
         if(_prevBtn)
         {
            _prevBtn.Destroy();
         }
         numberClass = null;
         showPage(0,-1);
      }
   }
}

