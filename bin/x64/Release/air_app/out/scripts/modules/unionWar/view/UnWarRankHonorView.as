package modules.unionWar.view
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.net.AssetItem;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.PageNumberComponent;
   import viewers.component.PageNumberInputComponent;
   
   public class UnWarRankHonorView extends UnWarViewBase
   {
      
      private var totalPage:int;
      
      private var _pageNumberInput:PageNumberInputComponent;
      
      private var _data0:Array;
      
      private var _data1:Array;
      
      private var _data2:Array;
      
      private var _data3:Array;
      
      private var _data4:Array;
      
      private var currData:Array;
      
      private const onePageNumMax:int = 5;
      
      private var perItemTotal:int = 9;
      
      private var _listItems:Array = [];
      
      private var _itemBgs:Object;
      
      private var _tabBars:Vector.<MovieButton>;
      
      private var _currTabType:int = 0;
      
      private var _currPage:int = 0;
      
      private var _data:Object;
      
      private var _pageC:PageNumberComponent;
      
      private var _tempTxt:TextField;
      
      private var _tipEvents:Array = [];
      
      public function UnWarRankHonorView(param1:AssetItem, param2:Object)
      {
         super(param1);
         this._data = param2;
         init();
         selectTab(0);
      }
      
      private function onGetData() : void
      {
         var _loc1_:int = 0;
         if(_deleted)
         {
            return;
         }
         currData = [];
         totalPage = 0;
         currData = this._data.rankInfo[this._currTabType + 1];
         _loc1_ = 0;
         while(_loc1_ < currData.length)
         {
            currData[_loc1_].rank = _loc1_ + 1;
            _loc1_++;
         }
         totalPage = Math.ceil(currData.length / perItemTotal);
      }
      
      private function init() : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc7_:TextField = null;
         var _loc5_:MovieButton = null;
         var _loc1_:Bitmap = getBitmap("maskbg");
         _loc1_.width = 940;
         _loc1_.height = 590;
         this.addChild(_loc1_);
         _loc1_ = getBitmap("honor_bg");
         _loc1_.x = 76;
         _loc1_.y = 29;
         addChild(_loc1_);
         var _loc2_:SimpleButton = getSimpleButton("btn_close");
         _loc2_.name = "btn_close";
         _loc2_.addEventListener("click",onBtnClick);
         _loc2_.x = 800;
         _loc2_.y = 33;
         this.addChild(_loc2_);
         _loc1_ = getBitmap("honor_title");
         _loc1_.x = 426;
         _loc1_.y = 38;
         addChild(_loc1_);
         this._tabBars = new Vector.<MovieButton>();
         var _loc8_:Array = [{
            "name":"1",
            "label":"青龙"
         },{
            "name":"2",
            "label":"白虎"
         },{
            "name":"3",
            "label":"朱雀"
         },{
            "name":"4",
            "label":"玄武"
         }];
         var _loc4_:int = 125;
         _loc6_ = 0;
         while(_loc6_ < _loc8_.length)
         {
            _loc3_ = getMovieClip("tab_bar");
            _loc3_.scaleX = 0.83;
            _loc7_ = createTextField(_loc4_,89,_loc3_.width,1,"center",16,5251584);
            _loc7_.text = _loc8_[_loc6_].label;
            _loc5_ = new MovieButton(_loc3_,onBtnBarClick,true);
            this._tabBars.push(_loc5_);
            _loc5_.data = _loc6_;
            addChild(_loc3_);
            this.addChild(_loc7_);
            _loc3_.name = "tab_bar_" + _loc6_;
            _loc3_.x = _loc4_;
            _loc3_.y = 81;
            _loc3_.buttonMode = true;
            _loc4_ += _loc3_.width + 2;
            _loc6_++;
         }
         _itemBgs = [];
         createSearch();
      }
      
      protected function createPageNumberComponent() : void
      {
         if(this._pageC)
         {
            _pageC.removeEventListener("select",onPageSelect);
            this._pageC.destroy();
            this._pageC = null;
         }
         var _loc3_:Class = MaterialManager.getIns().getClass("btn_prev_prev");
         var _loc2_:Class = MaterialManager.getIns().getClass("btn_prev");
         var _loc1_:Class = MaterialManager.getIns().getClass("btn_next");
         var _loc4_:Class = MaterialManager.getIns().getClass("btn_next_next");
         _pageC = new PageNumberComponent(totalPage,5,_loc1_,_loc2_,_loc3_,_loc4_,MaterialManager.getIns().getClass("btn_page_bg"));
         addChild(_pageC);
         _pageC.x = 144;
         _pageC.y = 509;
         _pageC.addEventListener("select",onPageSelect);
      }
      
      protected function onPageSelect(param1:Event) : void
      {
         var _loc2_:int = _pageC.currPage;
         this._currPage = _loc2_ - 1;
         clearList();
         showList(_loc2_);
      }
      
      private function createSearch() : void
      {
         var _loc3_:int = 200;
         _pageNumberInput = new PageNumberInputComponent(10,4);
         addChild(_pageNumberInput);
         _pageNumberInput.x = 354 + _loc3_;
         _pageNumberInput.y = 508;
         var _loc2_:Class = MaterialManager.getIns().getClass("btn_page_bg");
         var _loc5_:MovieClip = new _loc2_();
         _loc5_.mouseEnabled = _loc5_.mouseChildren = false;
         _loc5_.gotoAndStop(3);
         _loc5_.x = 61;
         _loc5_.y = 2;
         _pageNumberInput.addChild(_loc5_);
         var _loc7_:TextField = TextManager.createInputTextField(62,3,40,25,"center",18);
         _loc7_.name = "text_input";
         _loc7_.maxChars = 4;
         _loc7_.restrict = "0-9";
         _pageNumberInput.addChild(_loc7_);
         _loc7_.text = _data.unionWar + "";
         var _loc6_:TextField = this.createTextField(32,3,100,20,"center",18,6233605);
         _loc6_.name = "label";
         _loc6_.text = "第           届";
         _pageNumberInput.addChild(_loc6_);
         var _loc4_:Array = _pageNumberInput.createMovieButton(getClass("btn_prev"),getClass("btn_next"),_loc7_,_loc6_,null);
         _loc4_[1].mc.x = 131;
         var _loc1_:SimpleButton = getSimpleButton("btn_search");
         _loc1_.name = "btn_search";
         _loc1_.addEventListener("click",onBtnClick);
         _loc1_.x = 521 + _loc3_;
         _loc1_.y = 511;
         this.addChild(_loc1_);
      }
      
      private function onBtnBarClick(param1:int) : void
      {
         selectTab(param1);
      }
      
      private function selectTab(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieButton = null;
         _loc4_ = 0;
         while(_loc4_ < this._tabBars.length)
         {
            _loc2_ = this._tabBars[_loc4_];
            _loc2_.enabled = true;
            _loc2_.mc.gotoAndStop(1);
            if(_loc2_.data == param1)
            {
               _loc2_.enabled = false;
               _loc2_.mc.gotoAndStop(2);
            }
            _loc4_++;
         }
         this._currTabType = param1;
         var _loc3_:UnWarRankHonorView = this;
         onGetData();
         _loc3_.clearList();
         _loc3_.showList(1);
         _loc3_.createPageNumberComponent();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_search":
               this.onbtn_search();
         }
      }
      
      private function onbtn_search() : void
      {
         var self:UnWarRankHonorView;
         var page:int = _pageNumberInput.currPage;
         if(this._currPage == page - 1)
         {
            return;
         }
         this._currPage = page - 1;
         self = this;
         UnionWarManager.getIns().getUserRank(1,function(param1:*):void
         {
            if(param1.code == 200)
            {
               self._data = param1;
               self.onGetData();
               self.clearList();
               self.showList(1);
            }
         });
      }
      
      private function clearList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._tipEvents.length)
         {
            this._tipEvents[_loc2_].removeAll();
            _loc2_++;
         }
         this._tipEvents.length = 0;
         _loc2_ = 0;
         while(_loc2_ < _listItems.length)
         {
            cleanAsset(_listItems[_loc2_]);
            _loc2_++;
         }
         _listItems.length = 0;
         _loc1_ = 0;
         while(_loc1_ < _itemBgs.length)
         {
            _itemBgs[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function showList(param1:int) : void
      {
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:Sprite = null;
         var _loc2_:int = int(currData.length);
         _loc4_ = currData.slice((param1 - 1) * perItemTotal,param1 * perItemTotal);
         _loc2_ = int(_loc4_.length);
         var _loc7_:int = 0;
         var _loc6_:int = 142;
         var _loc3_:int = 40;
         _loc8_ = 0;
         while(_loc8_ < _loc2_)
         {
            _loc5_ = buildItem(_loc4_[_loc8_]);
            _loc5_.x = 126;
            _loc5_.y = _loc6_;
            _listItems.push(_loc5_);
            _loc6_ += _loc3_;
            _loc8_++;
         }
      }
      
      private function buildItem(param1:*) : Sprite
      {
         var _loc4_:Bitmap = null;
         var _loc5_:TextField = null;
         var _loc9_:TextFormat = null;
         var _loc10_:BitmapData = null;
         var _loc7_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc8_:Sprite = new Sprite();
         addChild(_loc8_);
         if(param1.rank < 4)
         {
            _loc4_ = getBitmap("honor_rank_icon" + param1.rank);
            _loc8_.addChild(_loc4_);
            _loc4_.x = 31;
            _loc4_.y = 1;
            _loc4_.scaleX = _loc4_.scaleY = 0.85;
         }
         else
         {
            _loc5_ = this._tempTxt;
            if(!this._tempTxt)
            {
               _loc5_ = new TextField();
               this._tempTxt = _loc5_;
               _loc5_.selectable = false;
               _loc5_.mouseEnabled = false;
               _loc5_.embedFonts = true;
               _loc5_.autoSize = "left";
               _loc9_ = new TextFormat();
               _loc9_.font = TextManager.fonts["Font1"];
               _loc9_.size = 18;
               _loc9_.color = 6233605;
               _loc5_.defaultTextFormat = _loc9_;
            }
            _loc5_.text = param1.rank;
            _loc10_ = new BitmapData(38,38,true,0);
            _loc7_ = _loc10_.width / 2 - _loc5_.width / 2;
            _loc3_ = _loc10_.height / 2 - _loc5_.textHeight / 2;
            _loc10_.draw(_loc5_,new Matrix(1,0,0,1,_loc7_,_loc3_));
            _loc5_.visible = false;
            _loc4_ = new Bitmap(_loc10_);
            _loc8_.addChild(_loc4_);
            _loc4_.x = 30;
            _loc4_.y = 1;
         }
         var _loc2_:int = 8;
         var _loc6_:String = param1.userName;
         _loc5_ = createTextField(87,_loc2_,150,1,"center",18,0,false,0,_loc6_);
         _loc8_.addChild(_loc5_);
         setTimeout(o1111,100,_loc5_,param1.uid,0);
         _loc5_ = createTextField(247,_loc2_,170,1,"center",18,6233605,false,0,param1.leagueName);
         _loc8_.addChild(_loc5_);
         _loc5_ = createTextField(409,_loc2_,150,1,"center",18,6233605,false,0,param1.power);
         _loc8_.addChild(_loc5_);
         _loc5_ = createTextField(530,_loc2_,150,1,"center",18,6233605,false,0,param1.score);
         _loc8_.addChild(_loc5_);
         return _loc8_;
      }
      
      private function onIconLoadComplete(... rest) : void
      {
         if(_deleted)
         {
            return;
         }
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Bitmap = _loc3_.param as Bitmap;
         _loc2_.bitmapData = _loc3_.bitmap.bitmapData.clone();
      }
      
      private function o1111(param1:TextField, param2:Number, param3:*) : void
      {
         this.createTxtTipEvent(param1,param2,param3);
      }
      
      private function createTxtTipEvent(param1:TextField, param2:*, param3:*) : void
      {
         var txtTip:TipEvent;
         var rec:Rectangle;
         var txtName:TextField = param1;
         var uid:* = param2;
         var rid:* = param3;
         if(this._deleted)
         {
            return;
         }
         txtTip = new TipEvent(this);
         rec = txtName.getBounds(this);
         txtTip.addRectEvent(uid + rid,rec,0,"单击查看个人资料");
         txtTip.addClickEvent(uid + rid,function():void
         {
            MenuManager.getIns().lookPersonMenu(txtName);
            MenuManager.getIns().backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function(param1:Object):void
               {
                  if(param1 == 0)
                  {
                     Unify.sendNotification("CMD_PERSON_SHOW",{
                        "uid":uid,
                        "rid":rid,
                        "index":0
                     },"person");
                  }
                  else if(param1 == 1)
                  {
                     Unify.sendNotification("CMD_PERSON_SHOW",{
                        "uid":uid,
                        "rid":rid,
                        "index":0
                     },"personalShow");
                  }
               };
            })();
            TipsManager.getIns().removeTips();
         },1);
         this._tipEvents.push(txtTip);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._tabBars.length = 0;
         this._tabBars = null;
         this._pageNumberInput.destroy();
         this._pageNumberInput = null;
         this.currData = null;
         this._listItems = null;
         this._itemBgs = null;
         this._tempTxt = null;
      }
   }
}

