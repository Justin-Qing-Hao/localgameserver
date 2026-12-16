package modules.unionWar.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.utils.ArrayUtils;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import viewers.component.PageNumberComponent;
   import viewers.component.WButton;
   
   public class UnWarVoteView extends UnWarViewBase
   {
      
      private var totalPage:int;
      
      private var _pageC:PageNumberComponent;
      
      private var _datas:Array;
      
      private const onePageNumMax:int = 9;
      
      private const perItemTotal:int = 6;
      
      private var _listItems:Array = [];
      
      private var _itemBgs:Object;
      
      private var _cboxs:Array = [];
      
      private var _votes:Array = [];
      
      private var _isInVoting:Boolean;
      
      private var btn_vote:SimpleButton;
      
      public function UnWarVoteView(param1:AssetItem, param2:Object = null)
      {
         super(param1);
         param2 = param2;
         onGetData(param2);
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function onGetData(param1:Object) : void
      {
         var _loc10_:BitmapData = null;
         var _loc12_:int = 0;
         var _loc2_:Bitmap = null;
         var _loc5_:MovieClip = null;
         if(_deleted)
         {
            return;
         }
         _datas = [];
         for(var _loc11_:String in param1.voteInfo)
         {
            _datas.push({
               "id":_loc11_,
               "data":param1.voteInfo[_loc11_]
            });
         }
         _datas = ArrayUtils.randArray(_datas);
         _isInVoting = !unionWarVo.leagueWarVote;
         var _loc3_:Bitmap = getBitmap("maskbg");
         _loc3_.width = 940;
         _loc3_.height = 590;
         this.addChild(_loc3_);
         _loc3_ = getBitmap("tstp_bg");
         _loc3_.x = 71;
         _loc3_.y = 27;
         addChild(_loc3_);
         var _loc6_:SimpleButton = getSimpleButton("btn_close");
         _loc6_.name = "btn_close";
         _loc6_.addEventListener("click",onBtnClick);
         _loc6_.x = 793;
         _loc6_.y = 29;
         this.addChild(_loc6_);
         _loc3_ = getBitmap("rm_title1");
         _loc3_.x = 409;
         _loc3_.y = 36;
         addChild(_loc3_);
         _loc3_ = getBitmap("rm_title2");
         _loc3_.x = 128;
         _loc3_.y = 132;
         addChild(_loc3_);
         totalPage = Math.ceil(_datas.length / 6);
         _itemBgs = [];
         var _loc7_:Class = getClass("rm_item_bg");
         _loc10_ = new _loc7_();
         var _loc9_:int = 163;
         _loc12_ = 0;
         while(_loc12_ < 6)
         {
            _loc2_ = new Bitmap(_loc10_);
            _loc2_.name = "itembg" + _loc12_;
            _itemBgs.push(_loc2_);
            _loc2_.x = 128;
            _loc2_.y = _loc9_;
            _loc9_ += 47;
            addChild(_loc2_);
            _loc5_ = getMovieClip("rm_checkbox");
            _loc5_.x = 607;
            _loc5_.y = 12;
            _cboxs.push(_loc5_);
            _loc5_.addEventListener("click",this.onCheckBoxClick);
            _loc5_.buttonMode = true;
            _loc12_++;
         }
         createPageNumberComponent();
         showList(1);
         btn_vote = getSimpleButton("btn_vote");
         btn_vote.addEventListener("click",this.onbtn_vote);
         btn_vote.x = 414;
         btn_vote.y = 497;
         addChild(btn_vote);
         btn_vote.visible = _datas.length > 0 && _isInVoting;
         var _loc4_:TextField = createTextField(134,74,660,1,"center",18,5251584);
         var _loc8_:TextFormat = _loc4_.defaultTextFormat;
         _loc8_.align = "center";
         _loc4_.defaultTextFormat = _loc8_;
         _loc4_.text = ItemVoManager.getIns().getTipsContentById(1234) || "";
         this.addChild(_loc4_);
         _loc4_ = createTextField(536,503,222,1,"left",18,5251584);
         _loc4_.text = ItemVoManager.getIns().getTipsContentById(1235) || "";
         this.addChild(_loc4_);
      }
      
      protected function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         if(_votes.length >= unionWarVo.helpVo.voteNum && param1.currentTarget.currentFrame == 1)
         {
            CreateComponent.createAutoWarnBar("最多选择" + unionWarVo.helpVo.voteNum + "个盟主");
            return;
         }
         param1.currentTarget.gotoAndStop(param1.currentTarget.currentFrame == 1 ? 2 : 1);
         var _loc2_:int = int(param1.currentTarget.index);
         var _loc3_:* = _datas[_loc2_];
         if(param1.currentTarget.currentFrame == 2)
         {
            _votes.push(_loc2_);
         }
         else
         {
            _loc4_ = _votes.indexOf(_loc2_);
            if(_loc4_ != -1)
            {
               _votes.splice(_loc4_,1);
            }
         }
      }
      
      private function onbtn_vote(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this._votes.length)
         {
            _loc2_.push(this._datas[this._votes[_loc3_]].id);
            _loc3_++;
         }
         UnionWarManager.getIns().voteLeagueWar(_loc2_,this.onVoteComplete);
      }
      
      private function onVoteComplete(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         if(param1.code == 200)
         {
            _isInVoting = false;
            this.btn_vote.visible = false;
            _loc5_ = 0;
            while(_loc5_ < this._votes.length)
            {
               _loc2_ = this._votes[_loc5_];
               _loc3_ = this._datas[_loc2_];
               for(var _loc4_ in param1.vote)
               {
                  if(_loc4_ == _loc3_.id)
                  {
                     _loc3_.data.vote = param1.vote[_loc4_];
                  }
               }
               _loc5_++;
            }
            this.onPageSelect(null);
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
         var _loc3_:Class = MaterialManager.getIns().getClass("btn_prev_prev");
         var _loc2_:Class = MaterialManager.getIns().getClass("btn_prev");
         var _loc1_:Class = MaterialManager.getIns().getClass("btn_next");
         var _loc4_:Class = MaterialManager.getIns().getClass("btn_next_next");
         _pageC = new PageNumberComponent(totalPage,9,_loc1_,_loc2_,_loc3_,_loc4_,MaterialManager.getIns().getClass("btn_page_bg"));
         addChild(_pageC);
         _pageC.x = 128 + (336.5 - _pageC.width / 2);
         _pageC.y = 458;
         _pageC.addEventListener("select",onPageSelect);
      }
      
      protected function onPageSelect(param1:Event) : void
      {
         var _loc2_:int = _pageC.currPage;
         trace("page=" + _loc2_);
         clearList();
         showList(_loc2_);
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
         var _loc7_:int = 0;
         var _loc4_:Sprite = null;
         var _loc2_:int = 6;
         var _loc3_:int = (param1 - 1) * _loc2_;
         _loc2_ += _loc3_;
         if(_loc2_ > _datas.length)
         {
            _loc2_ = int(_datas.length);
         }
         var _loc6_:int = 0;
         var _loc5_:int = 163;
         _loc7_ = _loc3_;
         while(_loc7_ < _loc2_)
         {
            _loc4_ = buildItem(_datas[_loc7_]);
            _loc4_.x = 128;
            _loc4_.y = _loc5_;
            _listItems.push(_loc4_);
            _itemBgs[_loc6_].visible = true;
            if(this._isInVoting)
            {
               MovieClip(_cboxs[_loc6_]).gotoAndStop(1);
               _loc4_.addChild(_cboxs[_loc6_]);
               _loc4_.getChildByName("txt_voteCount").visible = false;
               _cboxs[_loc6_]["index"] = _loc7_;
               if(_votes.indexOf(_loc7_) > -1)
               {
                  _cboxs[_loc6_].gotoAndStop(2);
               }
            }
            _loc6_++;
            _loc5_ += 47;
            _loc7_++;
         }
      }
      
      private function buildItem(param1:*) : Sprite
      {
         var _loc5_:Sprite = new Sprite();
         addChild(_loc5_);
         var _loc2_:int = 10;
         var _loc4_:String = Unify.getSimpleString(param1.data.userInfo.name,9);
         var _loc3_:TextField = createTextField(12,_loc2_,112,1,"center",16,0,false,0,_loc4_);
         _loc5_.addChild(_loc3_);
         _loc3_ = createTextField(161,_loc2_,96,1,"center",16,6233605,false,0,param1.data.userInfo.power);
         _loc5_.addChild(_loc3_);
         _loc4_ = Unify.getSimpleString(param1.data.userInfo.leagueName,9);
         _loc3_ = createTextField(285,_loc2_,112,1,"center",16,6233605,false,0,_loc4_);
         _loc5_.addChild(_loc3_);
         _loc3_ = createTextField(454,_loc2_,55,1,"center",16,6233605,false,0,"Lv." + param1.data.userInfo.level);
         _loc5_.addChild(_loc3_);
         _loc3_ = createTextField(591,_loc2_,45,1,"center",16,6233605,false,0,param1.data.vote);
         _loc3_.name = "txt_voteCount";
         _loc5_.addChild(_loc3_);
         return _loc5_;
      }
      
      private function cleanAsset(param1:Sprite) : void
      {
         var _loc2_:DisplayObject = null;
         if(!param1)
         {
            return;
         }
         while(param1.numChildren > 0)
         {
            _loc2_ = param1.getChildAt(0);
            if(_loc2_ is Bitmap)
            {
               Bitmap(_loc2_).bitmapData.dispose();
            }
            if(_loc2_ is WButton)
            {
               WButton(_loc2_).destroy();
            }
            param1.removeChild(_loc2_);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._pageC.destroy();
         this._pageC = null;
         this._votes = null;
         this._datas = null;
         this._cboxs = null;
         this._listItems = null;
         this._itemBgs = null;
         this.btn_vote = null;
      }
   }
}

