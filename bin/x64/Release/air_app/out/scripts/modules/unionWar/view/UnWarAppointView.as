package modules.unionWar.view
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import viewers.component.PageNumberComponent;
   
   public class UnWarAppointView extends UnWarViewBase
   {
      
      private var totalPage:int;
      
      private var _pageC:PageNumberComponent;
      
      private var _datas:Array;
      
      private const onePageNumMax:int = 9;
      
      private const perItemTotal:int = 7;
      
      private var _listItems:Array = [];
      
      private var _itemBgs:Object;
      
      private var _cboxs:Array = [];
      
      private var _votes:Array = [];
      
      private var _isInVoting:Boolean;
      
      private var btn_appoint:SimpleButton;
      
      private var staff:Array;
      
      private var currData:*;
      
      public function UnWarAppointView(param1:AssetItem, param2:Object = null)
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
         var _loc5_:int = 0;
         var _loc14_:BitmapData = null;
         var _loc6_:int = 0;
         var _loc2_:Bitmap = null;
         var _loc9_:MovieClip = null;
         if(_deleted)
         {
            return;
         }
         _datas = [];
         for(var _loc13_:String in param1.voteInfo)
         {
            if(_loc13_ != param1.leaderId)
            {
               _datas.push({
                  "id":Number(_loc13_),
                  "data":param1.voteInfo[_loc13_]
               });
            }
         }
         staff = param1.staff || [];
         _loc5_ = 0;
         while(_loc5_ < staff.length)
         {
            staff[_loc5_] = Number(staff[_loc5_]);
            _loc5_++;
         }
         _isInVoting = staff.length == 0;
         var _loc7_:Boolean = param1.leaderId == UserModelManager.getIns().getCurretPlayerInfo().uid;
         if(!_loc7_)
         {
            _isInVoting = false;
         }
         _isInVoting = true;
         var _loc8_:Bitmap = getBitmap("maskbg");
         _loc8_.width = 940;
         _loc8_.height = 590;
         this.addChild(_loc8_);
         _loc8_ = getBitmap("rm_bg");
         _loc8_.x = 71;
         _loc8_.y = 27;
         addChild(_loc8_);
         var _loc10_:TextField = createTextField(134,74,660,1,"center",18,5251584);
         var _loc4_:TextFormat = _loc10_.defaultTextFormat;
         _loc4_.align = "center";
         _loc10_.defaultTextFormat = _loc4_;
         _loc10_.text = ItemVoManager.getIns().getTipsContentById(1233) || "";
         this.addChild(_loc10_);
         var _loc11_:SimpleButton = getSimpleButton("btn_close");
         _loc11_.name = "btn_close";
         _loc11_.addEventListener("click",onBtnClick);
         _loc11_.x = 793;
         _loc11_.y = 29;
         this.addChild(_loc11_);
         _loc8_ = getBitmap("rm_title3");
         _loc8_.x = 409;
         _loc8_.y = 36;
         addChild(_loc8_);
         _loc8_ = getBitmap("rm_title4");
         _loc8_.x = 128;
         _loc8_.y = 137;
         addChild(_loc8_);
         totalPage = Math.ceil(_datas.length / 7);
         _itemBgs = [];
         var _loc3_:Class = getClass("rm_item_bg");
         _loc14_ = new _loc3_();
         var _loc12_:int = 168;
         _loc6_ = 0;
         while(_loc6_ < 7)
         {
            _loc2_ = new Bitmap(_loc14_);
            _loc2_.name = "itembg" + _loc6_;
            _itemBgs.push(_loc2_);
            _loc2_.x = 128;
            _loc2_.y = _loc12_;
            _loc12_ += 47;
            addChild(_loc2_);
            _loc2_.visible = false;
            _loc9_ = getMovieClip("rm_checkBtns");
            _loc9_.x = _loc2_.x + 607;
            _loc9_.y = _loc2_.y + 21;
            _cboxs.push(_loc9_);
            _loc9_.addEventListener("click",this.onCheckBoxClick);
            _loc9_.buttonMode = true;
            addChild(_loc9_);
            _loc9_.gotoAndStop(1);
            _loc9_.visible = false;
            _loc6_++;
         }
         createPageNumberComponent();
         showList(1);
      }
      
      protected function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = param1.currentTarget.currentFrame == 1;
         var _loc2_:int = int(param1.currentTarget.index);
         UnionWarManager.getIns().setLeagueWarStaff((currData = _datas[_loc2_]).id,this.onVoteComplete);
      }
      
      private function onbtn_appoint(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this._votes.length)
         {
            _loc2_.push(this._datas[this._votes[_loc3_]].id);
            _loc3_++;
         }
         UnionWarManager.getIns().setLeagueWarStaff(_loc2_,this.onVoteComplete);
      }
      
      private function onVoteComplete(param1:Object) : void
      {
         if(param1.code == 200)
         {
            _isInVoting = false;
            if(param1.message)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CODE_ERROR",param1.message);
            }
            this.staff = param1.staffs;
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
         _pageC.y = 516;
         _pageC.addEventListener("select",onPageSelect);
      }
      
      protected function onPageSelect(param1:Event) : void
      {
         var _loc2_:int = _pageC.currPage;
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
            _cboxs[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function showList(param1:int) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Sprite = null;
         var _loc2_:int = 7;
         var _loc3_:int = (param1 - 1) * _loc2_;
         _loc2_ += _loc3_;
         if(_loc2_ > _datas.length)
         {
            _loc2_ = int(_datas.length);
         }
         var _loc6_:int = 0;
         var _loc5_:int = 168;
         _loc7_ = _loc3_;
         while(_loc7_ < _loc2_)
         {
            _loc4_ = buildItem(_datas[_loc7_]);
            _loc4_.x = 128;
            _loc4_.y = _loc5_;
            _listItems.push(_loc4_);
            _itemBgs[_loc6_].visible = true;
            _cboxs[_loc6_].visible = true;
            _cboxs[_loc6_]["index"] = _loc7_;
            if(staff.indexOf(_datas[_loc7_].id) > -1)
            {
               _cboxs[_loc6_].gotoAndStop(2);
            }
            else
            {
               MovieClip(_cboxs[_loc6_]).gotoAndStop(1);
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
         return _loc5_;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._cboxs.length)
         {
            this._cboxs[_loc1_].removeEventListener("click",this.onCheckBoxClick);
            _loc1_++;
         }
         this._cboxs.length = 0;
         super.destroy();
         this._pageC.destroy();
         this._pageC = null;
         this._votes = null;
         this._datas = null;
         this._cboxs = null;
         this._listItems = null;
         this._itemBgs = null;
         this.btn_appoint = null;
      }
   }
}

