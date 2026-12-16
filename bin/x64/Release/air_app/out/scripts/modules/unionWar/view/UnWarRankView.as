package modules.unionWar.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.MaterialManager;
   import org.moon.TextManager;
   import viewers.component.PageNumberInputComponent;
   
   public class UnWarRankView extends UnWarViewBase
   {
      
      private var perItemTotal:int = 4;
      
      private var currData:Object;
      
      private var _listItems:Array = [];
      
      private var _currPage:int = 0;
      
      private var _pageC:PageNumberInputComponent;
      
      private var totalPage:int;
      
      public function UnWarRankView(param1:AssetItem, param2:Object)
      {
         super(param1);
         this.currData = param2;
         init();
      }
      
      public function get fortCfg() : Object
      {
         return UnionWarManager.getIns().getUnionWarFortById(currData.attr);
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function init() : void
      {
         var _loc1_:Bitmap = getBitmap("maskbg");
         _loc1_.width = 940;
         _loc1_.height = 590;
         this.addChild(_loc1_);
         _loc1_ = getBitmap("rank_bg");
         _loc1_.smoothing = true;
         _loc1_.x = 53;
         _loc1_.y = 30;
         addChild(_loc1_);
         var _loc2_:SimpleButton = getSimpleButton("btn_close");
         _loc2_.name = "btn_close";
         _loc2_.addEventListener("click",onBtnClick);
         _loc2_.x = 822;
         _loc2_.y = 65;
         this.addChild(_loc2_);
         _loc2_ = getSimpleButton("btn_honor");
         _loc2_.name = "btn_honor";
         _loc2_.addEventListener("click",onBtnClick);
         _loc2_.x = 150;
         _loc2_.y = 487;
         this.addChild(_loc2_);
         var _loc3_:Array = [{
            "rank":1,
            "camp":1
         },{
            "rank":2,
            "camp":2
         },{
            "rank":3,
            "camp":3
         },{
            "rank":4,
            "camp":4
         }];
         showList(currData.rankInfo);
         createPage();
      }
      
      private function createPage() : void
      {
         _pageC = new PageNumberInputComponent(10,4);
         addChild(_pageC);
         _pageC.x = 344;
         _pageC.y = 518;
         var _loc2_:Class = MaterialManager.getIns().getClass("btn_page_bg");
         var _loc4_:MovieClip = new _loc2_();
         _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
         _loc4_.gotoAndStop(3);
         _loc4_.x = 61;
         _loc4_.y = 2;
         _pageC.addChild(_loc4_);
         var _loc6_:TextField = TextManager.createInputTextField(62,3,40,25,"center",18);
         _loc6_.name = "text_input";
         _loc6_.maxChars = 4;
         _loc6_.restrict = "0-9";
         _pageC.addChild(_loc6_);
         _loc6_.text = this.currData.unionWar + "";
         var _loc5_:TextField = this.createTextField(32,3,100,20,"center",18,6233605);
         _loc5_.name = "label";
         _loc5_.text = "第           届";
         _pageC.addChild(_loc5_);
         var _loc3_:Array = _pageC.createMovieButton(getClass("btn_prev"),getClass("btn_next"),_loc6_,_loc5_,null);
         _loc3_[1].mc.x = 131;
         var _loc1_:SimpleButton = getSimpleButton("btn_search");
         _loc1_.name = "btn_search";
         _loc1_.addEventListener("click",onBtnClick);
         _loc1_.x = 511;
         _loc1_.y = 520;
         this.addChild(_loc1_);
      }
      
      private function showList(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Sprite = null;
         var _loc2_:int = int(param1.length);
         var _loc6_:int = 0;
         var _loc5_:int = 145;
         var _loc3_:int = 86;
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            param1[_loc7_].rank = _loc7_ + 1;
            _loc4_ = buildItem(param1[_loc7_]);
            _listItems.push(_loc4_);
            _loc4_.x = 138;
            _loc4_.y = _loc5_;
            _loc6_++;
            _loc5_ += _loc3_;
            _loc7_++;
         }
      }
      
      private function buildItem(param1:*) : Sprite
      {
         var _loc6_:TextField = null;
         var _loc8_:Sprite = new Sprite();
         addChild(_loc8_);
         var _loc5_:Bitmap = getBitmap("rank_itemBg_camp" + param1.camp);
         _loc8_.addChild(_loc5_);
         _loc5_.y = x;
         _loc5_ = getBitmap("rank_itemBg_rank" + param1.rank);
         _loc8_.addChild(_loc5_);
         _loc5_ = getBitmap("rank_icon" + param1.rank);
         _loc8_.addChild(_loc5_);
         _loc5_.x = 12;
         _loc5_.y = 12;
         var _loc4_:Bitmap = new Bitmap();
         _loc8_.addChild(_loc4_);
         _loc4_.x = 93;
         _loc4_.y = 16;
         _loc4_.scaleX = _loc4_.scaleY = 0.86;
         var _loc3_:int = int(param1.camp);
         AssetManager.getIns().loadAsset(AssetsURL.getIconUrl("unionWar/camp" + _loc3_ + ".png"),"pic",onIconLoadComplete,null,0,0,_loc4_);
         var _loc2_:int = 30;
         var _loc7_:String = param1.leaderName1 || "";
         _loc6_ = createTextField(157,_loc2_,150,1,"center",18,1773835,false,0,_loc7_);
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(306,_loc2_,150,1,"center",18,1773835,false,0,param1.leaderName2 || "");
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(429,_loc2_,150,1,"center",18,1773835,false,0,param1.userName || "MVP");
         _loc8_.addChild(_loc6_);
         _loc6_ = createTextField(529,_loc2_,150,1,"center",18,1773835,false,0,param1.power || "");
         _loc8_.addChild(_loc6_);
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
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_search":
               this.search();
               break;
            case "btn_reward":
               this.showReward();
               break;
            case "btn_honor":
               this.showHonor();
         }
      }
      
      private function showReward() : void
      {
      }
      
      private function showHonor() : void
      {
         var self:UnWarRankView = this;
         var c:int = unionWarVo.unionWar;
         UnionWarManager.getIns().getUserRank(c,function(param1:*):void
         {
            if(param1.code == 200)
            {
               param1.unionWar = c;
               self.addChild(new UnWarRankHonorView(self._ass,param1));
            }
         });
      }
      
      private function search() : void
      {
         this.onPageSelect(null);
      }
      
      protected function onPageSelect(param1:Event) : void
      {
         var self:UnWarRankView;
         var event:Event = param1;
         var page:int = _pageC.currPage;
         if(this._currPage == page - 1)
         {
         }
         this._currPage = page - 1;
         self = this;
         UnionWarManager.getIns().getCampRank(page,function(param1:*):void
         {
            if(param1.code == 200)
            {
               self.onGetData(param1);
               self.clearList();
               self.showList(param1.rankInfo);
            }
         });
      }
      
      private function onGetData(param1:Object) : void
      {
         if(_deleted)
         {
            return;
         }
         currData = [];
         totalPage = 0;
      }
      
      private function clearList() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _listItems.length)
         {
            cleanAsset(_listItems[_loc1_]);
            _loc1_++;
         }
         _listItems.length = 0;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         _pageC.destroy();
         _pageC = null;
      }
   }
}

