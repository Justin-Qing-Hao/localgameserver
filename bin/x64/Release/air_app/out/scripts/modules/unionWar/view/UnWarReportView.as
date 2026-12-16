package modules.unionWar.view
{
   import com.bit101.components.HBox;
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.StringUtil;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.setTimeout;
   import models.managers.DateModelManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.PageNumberComponent;
   
   public class UnWarReportView extends UnWarViewBase
   {
      
      private var totalPage:int;
      
      private var _pageC:PageNumberComponent;
      
      private var _data0:Object;
      
      private var _data1:Object;
      
      private var _data2:Object;
      
      private var _data3:Object;
      
      private var _data4:Object;
      
      private var _datas:Array;
      
      private const onePageNumMax:int = 5;
      
      private var perItemTotal:int = 10;
      
      private var _listItems:Array = [];
      
      private var _itemBgs:Object;
      
      private var _itemBgs2:Object;
      
      private var btn_send:SimpleButton;
      
      private var _tabBar2:MovieButton;
      
      private var _tabBars:Vector.<MovieButton>;
      
      private var text_input:TextField;
      
      private var _currTabType:int = 1;
      
      private var _currPage:int = 0;
      
      private var currItemType:int;
      
      private const VGP1:int = 38;
      
      private const VGP2:int = 82;
      
      private var _tipEvents:Array = [];
      
      private var barrStr:Array;
      
      public function UnWarReportView(param1:AssetItem, param2:Object = null)
      {
         super(param1);
         init();
         if(param2)
         {
            this._data0 = param2;
         }
         selectTab(0);
      }
      
      private function onGetData(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(_deleted)
         {
            return;
         }
         _datas = [];
         totalPage = 0;
         if(param1.code == 200)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.result.length)
            {
               _datas.push(param1.result[_loc2_]);
               _loc2_++;
            }
            if(this.currItemType == 2)
            {
               perItemTotal = 4;
            }
            else
            {
               perItemTotal = 10;
            }
            totalPage = Math.ceil(_datas.length / perItemTotal);
         }
      }
      
      private function init() : void
      {
         var _loc5_:int = 0;
         var _loc10_:MovieClip = null;
         var _loc6_:TextField = null;
         var _loc4_:MovieButton = null;
         var _loc14_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc1_:Bitmap = null;
         var _loc13_:BitmapData = null;
         _loc7_ = 0;
         _loc1_ = null;
         if(_deleted)
         {
            return;
         }
         this.currItemType = 2;
         var _loc8_:Bitmap = getBitmap("maskbg");
         _loc8_.width = 940;
         _loc8_.height = 590;
         this.addChild(_loc8_);
         _loc8_ = getBitmap("ly_bg");
         _loc8_.x = 71;
         _loc8_.y = 27;
         addChild(_loc8_);
         var _loc9_:SimpleButton = getSimpleButton("btn_close");
         _loc9_.name = "btn_close";
         _loc9_.addEventListener("click",onBtnClick);
         _loc9_.x = 793;
         _loc9_.y = 29;
         this.addChild(_loc9_);
         _loc8_ = getBitmap("report_title");
         _loc8_.x = 436;
         _loc8_.y = 37;
         addChild(_loc8_);
         this._tabBars = new Vector.<MovieButton>();
         barrStr = [{
            "name":"all",
            "label":"阵营对战"
         },{
            "name":"青龙",
            "label":"青龙战报",
            "camp":1
         },{
            "name":"白虎",
            "label":"白虎战报",
            "camp":2
         },{
            "name":"朱雀",
            "label":"朱雀战报",
            "camp":3
         },{
            "name":"玄武",
            "label":"玄武战报",
            "camp":4
         }];
         var _loc3_:int = 128;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc10_ = getMovieClip("tab_bar");
            _loc6_ = createText(0,113);
            _loc6_.text = barrStr[_loc5_].label;
            _loc10_.addChild(_loc6_);
            _loc4_ = new MovieButton(_loc10_,onBtnBarClick,true);
            this._tabBars.push(_loc4_);
            _loc4_.data = _loc5_;
            addChild(_loc10_);
            _loc10_.name = "tab_bar_" + _loc5_;
            _loc10_.x = _loc3_;
            _loc10_.y = 87;
            _loc10_.buttonMode = true;
            this._tabBars[_loc5_] = _loc4_;
            _loc3_ += _loc10_.width + 2;
            _loc5_++;
         }
         _itemBgs = [];
         var _loc2_:Class = getClass("report_item_bg");
         _loc14_ = new _loc2_();
         var _loc12_:int = 130;
         _loc7_ = 0;
         while(_loc7_ < perItemTotal)
         {
            _loc1_ = new Bitmap(_loc14_);
            _loc1_.name = "itembg" + _loc7_;
            _itemBgs.push(_loc1_);
            _loc1_.x = 128;
            _loc1_.y = _loc12_;
            _loc12_ += 38;
            addChild(_loc1_);
            _loc1_.visible = false;
            _loc7_++;
         }
         _itemBgs2 = [];
         var _loc11_:Class = getClass("report_item_bg2");
         _loc13_ = new _loc11_();
         _loc12_ = 130;
         _loc7_ = 0;
         while(_loc7_ < perItemTotal)
         {
            _loc1_ = new Bitmap(_loc13_);
            _loc1_.name = "itembg2" + _loc7_;
            _itemBgs2.push(_loc1_);
            _loc1_.x = 128;
            _loc1_.y = _loc12_;
            _loc12_ += 82;
            addChild(_loc1_);
            _loc1_.visible = false;
            _loc7_++;
         }
         createBottom();
         hideBottom(true);
      }
      
      private function createBottom() : void
      {
         var _loc1_:Bitmap = getBitmap("text_input_bg");
         _loc1_.x = 539;
         _loc1_.y = 514;
         addChild(_loc1_);
         _loc1_.name = "text_input_bg";
         text_input = TextManager.createInputTextField(541,516,170,25,"none",16);
         text_input.name = "text_input";
         text_input.maxChars = 30;
         addChild(text_input);
         text_input.addEventListener("keyDown",onKeyD);
         text_input.text = "请输入回放码";
         text_input.addEventListener("focusIn",this.onActiveTextInput);
         text_input.addEventListener("focusOut",this.onDeActiveTextInput);
         btn_send = getSimpleButton("btn_send");
         btn_send.name = "btn_send";
         btn_send.addEventListener("click",this.onBtnClick);
         btn_send.x = 719;
         btn_send.y = 512;
         addChild(btn_send);
      }
      
      private function hideBottom(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc3_:Array = ["text_input_bg","text_input","btn_send"];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = this.getChildByName(_loc3_[_loc4_]);
            _loc2_.visible = !param1;
            _loc4_++;
         }
      }
      
      protected function onDeActiveTextInput(param1:Event) : void
      {
         if(this.text_input.text == "")
         {
            this.text_input.text = "请输入回放码";
         }
      }
      
      protected function onActiveTextInput(param1:Event) : void
      {
         if(this.text_input.text == "请输入回放码")
         {
            this.text_input.text = "";
         }
      }
      
      protected function onKeyD(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            this.onbtn_send();
         }
      }
      
      private function onBtnBarClick(param1:int) : void
      {
         selectTab(param1);
      }
      
      private function selectTab(param1:int) : void
      {
         var tb:MovieButton;
         var self:UnWarReportView;
         var type:int = param1;
         var i:int = 0;
         while(i < this._tabBars.length)
         {
            tb = this._tabBars[i];
            tb.enabled = true;
            tb.mc.gotoAndStop(1);
            if(tb.data == type)
            {
               tb.enabled = false;
               tb.mc.gotoAndStop(2);
            }
            i = i + 1;
         }
         this._currTabType = type;
         this.currItemType = this._currTabType == 0 ? 2 : 1;
         hideBottom(this._currTabType == 0);
         self = this;
         if(!this["_data" + this._currTabType])
         {
            UnionWarManager.getIns().getReports(UnionWarManager.getIns().curSession,this._currTabType,function(param1:*):void
            {
               self["_data" + self._currTabType] = param1;
               self.onGetData(param1);
               self.clearList();
               self.showList(1);
               self.createPageNumberComponent();
            });
         }
         else
         {
            self.onGetData(this["_data" + this._currTabType]);
            self.clearList();
            self.showList(1);
            self.createPageNumberComponent();
         }
      }
      
      private function onbtn_send() : void
      {
         var _loc1_:String = text_input.text;
         if(StringUtil.isWhitespace(_loc1_))
         {
            return;
         }
         playVideo(_loc1_);
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         var str:String;
         var self:UnWarReportView;
         var boo:Boolean = param1;
         if(boo)
         {
            str = text_input.text;
            self = this;
            UnionWarManager.getIns().addLeagueWarChat(str,this._currTabType,function(param1:*):void
            {
               self.text_input.text = "";
               self.selectTab(self._currTabType);
            });
         }
         else
         {
            Unify.alert(865);
         }
      }
      
      private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
      {
         return createTextField(param1,7,param2,25,"center",16,param3);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_send":
               this.onbtn_send();
         }
         var _loc2_:int = -1;
         if(param1.currentTarget.name.indexOf("btnPlayReport:") > -1)
         {
            _loc3_ = param1.currentTarget.name.split("btnPlayReport:")[1];
            System.setClipboard(_loc3_);
            this.playVideo(_loc3_);
         }
      }
      
      private function playVideo(param1:String) : void
      {
         UnionWarManager.getIns().playVideo(param1);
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
         _pageC.y = 510;
         _pageC.addEventListener("select",onPageSelect);
      }
      
      protected function onPageSelect(param1:Event) : void
      {
         var _loc2_:int = _pageC.currPage;
         this._currPage = _loc2_ - 1;
         clearList();
         showList(_loc2_);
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
         _loc1_ = 0;
         while(_loc1_ < _itemBgs2.length)
         {
            _itemBgs2[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function showList(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:Sprite = null;
         var _loc2_:int = int(_datas.length);
         _loc3_ = _datas.slice((param1 - 1) * perItemTotal,param1 * perItemTotal);
         _loc2_ = int(_loc3_.length);
         var _loc6_:int = 0;
         var _loc5_:int = 130;
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            if(currItemType == 1)
            {
               _loc4_ = buildItem(_loc3_[_loc7_]);
            }
            else if(currItemType == 2)
            {
               _loc4_ = buildItem2(_loc3_[_loc7_]);
            }
            _loc4_.x = 128;
            _loc4_.y = _loc5_;
            _listItems.push(_loc4_);
            if(currItemType == 1)
            {
               _itemBgs[_loc6_].visible = true;
            }
            else if(currItemType == 2)
            {
               _itemBgs2[_loc6_].visible = true;
            }
            _loc6_++;
            if(currItemType == 1)
            {
               _loc5_ += 38;
            }
            else if(currItemType == 2)
            {
               _loc5_ += 82;
            }
            _loc7_++;
         }
      }
      
      private function buildItem(param1:*) : Sprite
      {
         var _loc3_:Array = param1[1].split(";");
         var _loc9_:Number = Number(_loc3_[0]);
         var _loc2_:Number = Number(_loc3_[1]);
         var _loc12_:* = 0;
         var _loc14_:String = getFullString(_loc3_[2],15);
         var _loc13_:String = _loc3_[3];
         var _loc5_:int = int(_loc3_[4]);
         var _loc6_:String = _loc3_[5];
         _loc12_ ||= _loc3_[6];
         var _loc15_:Sprite = new Sprite();
         addChild(_loc15_);
         var _loc11_:SimpleButton = getSimpleButton("btn_hfm");
         _loc11_.x = 594;
         _loc11_.y = 6;
         var _loc8_:int = 8;
         var _loc4_:String = DateModelManager.getIns().getFullDateTimeHz(_loc9_);
         var _loc7_:HBox = new HBox(_loc15_);
         _loc7_.x = 38;
         _loc7_.y = _loc8_;
         var _loc10_:TextField = createTextField(0,0,112,1,"left",16,6233605,false,0,_loc4_);
         _loc7_.addChild(_loc10_);
         _loc10_.htmlText = "<font COLOR=\'#000000\'>" + _loc4_ + " " + "</font>";
         _loc7_.addChild(_loc10_);
         _loc10_ = createTextField(0,0,112,1,"left",16,6233605,false,0);
         _loc10_.htmlText = "<font COLOR=\'#ff4e00\'>" + _loc14_ + "</font>";
         setTimeout(o1111,200,_loc10_,_loc2_,_loc12_);
         _loc7_.addChild(_loc10_);
         _loc7_.draw();
         _loc10_ = createTextField(0,0,112,1,"left",16,6233605,false,0);
         _loc10_.htmlText = "<font COLOR=\'#5f1e05\'>攻击了 </font><font COLOR=\'#ff4e00\'>" + _loc13_ + "，" + "</font>" + "<font COLOR=\'#5f1e05\'>" + " </font>" + "<font COLOR=\'#c20101\'>" + "获得 " + _loc5_ + "分" + "</font>";
         _loc7_.addChild(_loc10_);
         _loc15_.addChild(_loc11_);
         _loc11_.addEventListener("click",this.onBtnClick);
         _loc11_.name = "btnPlayReport:" + _loc6_;
         return _loc15_;
      }
      
      private function o1111(param1:TextField, param2:Number, param3:*) : void
      {
         this.createTxtTipEvent(param1,param2,param3);
      }
      
      private function getFullString(param1:String, param2:int) : String
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes(param1);
         if(_loc3_.length > 14)
         {
            _loc3_.length = 14;
         }
         _loc3_.position = 0;
         return _loc3_.readUTFBytes(_loc3_.length);
      }
      
      private function buildItem2(param1:*) : Sprite
      {
         var _loc8_:Sprite = new Sprite();
         addChild(_loc8_);
         var _loc4_:Bitmap = new Bitmap();
         _loc8_.addChild(_loc4_);
         _loc4_.x = 49;
         _loc4_.y = 6;
         var _loc3_:int = int(param1.win);
         AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/camp" + _loc3_ + ".png"),"pic",onIconLoadComplete,null,0,0,_loc4_);
         var _loc10_:Bitmap = new Bitmap();
         _loc8_.addChild(_loc10_);
         _loc10_.x = 565;
         _loc10_.y = 6;
         var _loc5_:int = int(param1.fail);
         AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/camp" + _loc5_ + ".png"),"pic",onIconLoadComplete,null,0,0,_loc10_);
         var _loc2_:int = 25;
         var _loc7_:String = getCampName(_loc3_) + "阵营";
         var _loc6_:TextField = createTextField(113,_loc2_,180,1,"left",18,6170381,false,0,_loc7_);
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(113,_loc2_,180,1,"right",18,6170381,false,0,int(param1.score[0]) + "");
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(381,_loc2_,180,1,"left",18,6170381,false,0,int(param1.score[1]) + "");
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(381,_loc2_,180,1,"right",18,6170381,false,0,getCampName(_loc5_) + "阵营");
         _loc8_.addChild(_loc6_);
         var _loc9_:Bitmap = new Bitmap();
         _loc8_.addChild(_loc9_);
         AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/vs.png"),"pic",onIconLoadComplete,null,0,0,_loc9_);
         _loc9_.x = 309;
         _loc9_.y = 11;
         return _loc8_;
      }
      
      private function getCampName(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:int = int(barrStr.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = barrStr[_loc3_];
            if(_loc2_.camp == param1)
            {
               return _loc2_.name;
            }
            _loc3_++;
         }
         return "";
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
         if(text_input)
         {
            text_input.removeEventListener("focusIn",this.onActiveTextInput);
            text_input.removeEventListener("focusOut",this.onDeActiveTextInput);
            text_input.removeEventListener("keyDown",this.onKeyD);
         }
         super.destroy();
         this._pageC.destroy();
         this._pageC = null;
         this._datas = null;
         this._listItems = null;
         this._itemBgs = null;
         this._itemBgs2 = null;
         this.btn_send = null;
         this._data0 = null;
         this._data1 = null;
         this._data2 = null;
         this._data3 = null;
         this._data4 = null;
      }
   }
}

