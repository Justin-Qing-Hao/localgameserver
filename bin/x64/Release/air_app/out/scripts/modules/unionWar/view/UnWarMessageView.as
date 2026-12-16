package modules.unionWar.view
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.net.AssetItem;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import viewers.component.PageNumberComponent;
   
   public class UnWarMessageView extends UnWarViewBase
   {
      
      private var totalPage:int;
      
      private var _pageC:PageNumberComponent;
      
      private var _data1:Array;
      
      private var _data2:Array;
      
      private var _datas:Array;
      
      private const onePageNumMax:int = 5;
      
      private const perItemTotal:int = 8;
      
      private var _listItems:Array = [];
      
      private var _itemBgs:Object;
      
      private var btn_send:SimpleButton;
      
      private var _tabBar2:MovieButton;
      
      private var _tabBar1:MovieButton;
      
      private var text_input:TextField;
      
      private var _currTabType:int = 1;
      
      private var _currPage:int = 0;
      
      private var page1Response:Object;
      
      public function UnWarMessageView(param1:AssetItem, param2:Object = null)
      {
         super(param1);
         init();
         selectTab(1);
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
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
            while(_loc2_ < param1.rows.length)
            {
               _datas.push(param1.rows[_loc2_].split(";"));
               _loc2_++;
            }
            while(_datas.length > 8)
            {
               _datas.pop();
            }
            totalPage = Math.ceil(param1.total / 8);
         }
         this["_data" + _currTabType] = _datas;
         if(this._currPage == 0)
         {
            page1Response = param1;
         }
      }
      
      private function init() : void
      {
         var _loc11_:BitmapData = null;
         var _loc12_:int = 0;
         var _loc1_:Bitmap = null;
         if(_deleted)
         {
            return;
         }
         var _loc2_:Bitmap = getBitmap("maskbg");
         _loc2_.width = 940;
         _loc2_.height = 590;
         this.addChild(_loc2_);
         _loc2_ = getBitmap("ly_bg");
         _loc2_.x = 71;
         _loc2_.y = 27;
         addChild(_loc2_);
         var _loc4_:SimpleButton = getSimpleButton("btn_close");
         _loc4_.name = "btn_close";
         _loc4_.addEventListener("click",onBtnClick);
         _loc4_.x = 793;
         _loc4_.y = 29;
         this.addChild(_loc4_);
         _loc2_ = getBitmap("ly_title");
         _loc2_.x = 422;
         _loc2_.y = 36;
         addChild(_loc2_);
         var _loc7_:int = 128;
         var _loc5_:MovieClip = getMovieClip("tab_bar");
         var _loc10_:TextField = createText(0,113);
         _loc10_.text = "盟主留言";
         _loc5_.addChild(_loc10_);
         this._tabBar1 = new MovieButton(_loc5_,onBtnBarClick,true);
         this._tabBar1.data = 1;
         addChild(_loc5_);
         _loc5_.name = "tab_bar_1";
         _loc5_.x = _loc7_;
         _loc5_.y = 87;
         _loc5_.buttonMode = true;
         _loc7_ += _loc5_.width + 2;
         _loc5_ = getMovieClip("tab_bar");
         _loc10_ = createText(0,113);
         _loc10_.text = "阵营留言";
         _loc5_.addChild(_loc10_);
         this._tabBar2 = new MovieButton(_loc5_,onBtnBarClick,true);
         this._tabBar2.data = 2;
         addChild(_loc5_);
         _loc5_.name = "tab_bar_2";
         _loc5_.x = _loc7_;
         _loc5_.y = 87;
         _loc5_.buttonMode = true;
         _itemBgs = [];
         var _loc6_:Class = getClass("rm_item_bg");
         _loc11_ = new _loc6_();
         var _loc9_:int = 130;
         _loc12_ = 0;
         while(_loc12_ < 8)
         {
            _loc1_ = new Bitmap(_loc11_);
            _loc1_.name = "itembg" + _loc12_;
            _itemBgs.push(_loc1_);
            _loc1_.x = 128;
            _loc1_.y = _loc9_;
            _loc9_ += 47;
            addChild(_loc1_);
            _loc1_.visible = false;
            _loc12_++;
         }
         var _loc8_:Bitmap = getBitmap("text_input_bg");
         _loc8_.x = 539;
         _loc8_.y = 514;
         addChild(_loc8_);
         text_input = TextManager.createInputTextField(541,516,170,25,"none",16);
         text_input.maxChars = 20;
         addChild(text_input);
         text_input.addEventListener("keyDown",onKeyD);
         btn_send = getSimpleButton("btn_send");
         btn_send.addEventListener("click",this.onbtn_send);
         btn_send.x = 719;
         btn_send.y = 512;
         addChild(btn_send);
         var _loc3_:TextField = createTextField(440,84,350,1,"right",18,5251584);
         _loc3_.text = ItemVoManager.getIns().getTipsContentById(1236) || "";
         this.addChild(_loc3_);
         EventManager.on("onSendLwChat",this.onSendLwChat);
      }
      
      protected function onKeyD(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            this.onbtn_send(null);
         }
      }
      
      private function onBtnBarClick(param1:int) : void
      {
         selectTab(param1);
      }
      
      private function selectTab(param1:int) : void
      {
         var self:UnWarMessageView;
         var type:int = param1;
         this._tabBar1.enabled = true;
         this._tabBar1.mc.gotoAndStop(1);
         this._tabBar2.enabled = true;
         this._tabBar2.mc.gotoAndStop(1);
         this["_tabBar" + type].enabled = false;
         this["_tabBar" + type].mc.gotoAndStop(2);
         this._currTabType = type;
         page1Response = null;
         this._currPage = 0;
         self = this;
         UnionWarManager.getIns().getLeagueWarChat(this._currTabType,this._currPage,8,function(param1:*):void
         {
            self.onGetData(param1);
            self.clearList();
            self.showList(1);
            self.createPageNumberComponent();
         });
      }
      
      private function onbtn_send(param1:*) : void
      {
         trace("发送");
         var _loc2_:String = text_input.text;
         if(!_loc2_)
         {
            return;
         }
         Open4399Filter.getIns().checkString(_loc2_,checkCallBack);
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         var str:String;
         var self:UnWarMessageView;
         var boo:Boolean = param1;
         if(boo)
         {
            str = text_input.text;
            self = this;
            UnionWarManager.getIns().addLeagueWarChat(str,this._currTabType,function(param1:*):void
            {
               self.text_input.text = "";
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
         var _loc2_:* = param1.currentTarget.name;
         if("btn_close" === _loc2_)
         {
            this.destroy();
         }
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
         var self:UnWarMessageView;
         var event:Event = param1;
         var page:int = _pageC.currPage;
         this._currPage = page - 1;
         page1Response = null;
         self = this;
         UnionWarManager.getIns().getLeagueWarChat(this._currTabType,this._currPage,8,function(param1:*):void
         {
            self.onGetData(param1);
            self.clearList();
            self.showList(page);
         });
      }
      
      private function onSendLwChat(param1:Object) : void
      {
         var _loc3_:UnWarMessageView = null;
         var _loc2_:String = null;
         param1;
         if(_currTabType == param1.type && this._currPage == 0)
         {
            if(page1Response)
            {
               if(!page1Response.rows)
               {
                  page1Response.rows = [];
               }
               _loc3_ = this;
               _loc2_ = param1.time + ";" + param1.uid + ";" + param1.name + ";" + param1.content;
               page1Response.rows.unshift(_loc2_);
               _loc3_.onGetData(page1Response);
               _loc3_.clearList();
               _loc3_.showList(this._currPage + 1);
            }
         }
      }
      
      private function clearList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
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
         var _loc6_:int = 0;
         var _loc3_:Sprite = null;
         var _loc2_:int = int(_datas.length);
         var _loc5_:int = 0;
         var _loc4_:int = 130;
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc3_ = buildItem(_datas[_loc6_]);
            _loc3_.x = 128;
            _loc3_.y = _loc4_;
            _listItems.push(_loc3_);
            _itemBgs[_loc5_].visible = true;
            _loc5_++;
            _loc4_ += 47;
            _loc6_++;
         }
      }
      
      private function buildItem(param1:*) : Sprite
      {
         var _loc5_:Sprite = new Sprite();
         addChild(_loc5_);
         var _loc2_:int = 10;
         var _loc6_:String = this.getFullDateTimeHz(param1[0]);
         var _loc4_:String = Unify.getSimpleString(param1[2],6);
         var _loc7_:String = Unify.getSimpleString(param1[3],20,"...",false,true);
         var _loc3_:TextField = createTextField(12,_loc2_,112,1,"left",18,6233605,false,0,"");
         _loc5_.addChild(_loc3_);
         _loc3_.htmlText = "<font COLOR=\'#000000\'>" + _loc6_ + "  " + "</font>" + "<font COLOR=\'#5f1e05\'>" + _loc4_ + ": " + _loc7_ + "</font>";
         return _loc5_;
      }
      
      private function getFullDateTimeHz(param1:Number) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.time = param1;
         return int(_loc2_.month + 1) + "月" + _loc2_.date + "日 " + numberFormat(_loc2_.hours) + ":" + numberFormat(_loc2_.minutes) + "";
      }
      
      private function numberFormat(param1:int) : String
      {
         if(param1 >= 10)
         {
            return String(param1);
         }
         return "0" + param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         UnionWarManager.getIns().exitLeagueWarChatRoom();
         EventManager.off("onSendLwChat",this.onSendLwChat);
         this.btn_send.removeEventListener("click",this.onbtn_send);
         this.text_input.removeEventListener("keyDown",onKeyD);
         this._pageC.destroy();
         this._pageC = null;
         this._datas = null;
         this._listItems = null;
         this._itemBgs = null;
         this.btn_send = null;
      }
   }
}

