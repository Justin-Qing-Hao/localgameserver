package modules.cbw
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Expo;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.moon.TipsManager;
   
   public class CbwEditerTool extends Component
   {
      
      private var data:Object;
      
      private var ass:AssetItem;
      
      private var _ptoolbgMc:Object;
      
      private var _cardSprite:Sprite;
      
      private var _currentPage:int = 0;
      
      private var _totalPage:int = 2;
      
      private var _currentDrag:CbwCard;
      
      private var _cards:Array = [];
      
      private var _cardIcons:Array = [];
      
      public function CbwEditerTool(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:Object = null)
      {
         this.data = param4;
         this.ass = this.data.ass;
         super(param1,param2,param3);
      }
      
      override protected function addChildren() : void
      {
         super.addChildren();
         var _loc2_:Class = ass.getClass("ptoolbg") as Class;
         _ptoolbgMc = new _loc2_();
         this.addChild(_ptoolbgMc as DisplayObject);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(0);
         _loc1_.graphics.drawRect(89,0,758,130);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
         this._cardSprite = new Sprite();
         this._cardSprite.mask = _loc1_;
         this.addChild(_cardSprite);
         this.createHasCard();
         this._ptoolbgMc.btn_prev.addEventListener("click",onPrev);
         this._ptoolbgMc.btn_next.addEventListener("click",onNext);
         this.updateBtn();
      }
      
      protected function onPrev(param1:MouseEvent) : void
      {
         _currentPage = _currentPage - 1;
         this.move();
         this.updateBtn();
      }
      
      private function move() : void
      {
         TweenLite.to(this._cardSprite,0.4,{"x":-_currentPage * 758});
      }
      
      protected function onNext(param1:MouseEvent) : void
      {
         this._currentPage++;
         this.move();
         this.updateBtn();
      }
      
      private function updateBtn() : void
      {
         this._ptoolbgMc.btn_prev.mouseEnabled = true;
         this._ptoolbgMc.btn_prev.filters = null;
         this._ptoolbgMc.btn_next.mouseEnabled = true;
         this._ptoolbgMc.btn_next.filters = null;
         if(_currentPage == 0)
         {
            this._ptoolbgMc.btn_prev.mouseEnabled = false;
            this._ptoolbgMc.btn_prev.filters = [Filter.grayFilter];
         }
         if(_currentPage >= this._totalPage - 1)
         {
            this._ptoolbgMc.btn_next.mouseEnabled = false;
            this._ptoolbgMc.btn_next.filters = [Filter.grayFilter];
         }
      }
      
      private function createHasCard() : void
      {
         var _loc7_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:CbwCard = null;
         var _loc2_:Class = ass.getClass("pcard") as Class;
         var _loc6_:Number = 135;
         var _loc5_:Number = 61;
         var _loc4_:Number = 95;
         _loc7_ = 0;
         while(_loc7_ < this.data.data.length)
         {
            _loc1_ = this.data.data[_loc7_];
            _loc3_ = new CbwCard(_loc2_,_loc1_);
            this._cardSprite.addChild(_loc3_);
            _loc3_.mc["txt_card"].text = _loc3_.config.battleNum + "/" + _loc3_.config.battleNum;
            _loc3_.mc["txt_token"].text = _loc3_.config.token.toString();
            _loc3_.mc["cardItemVo"] = _loc1_.cardItemVo;
            _loc3_.mc["txt_level"].text = _loc3_.config.level + "阶";
            _loc3_.x = _loc6_;
            _loc3_.y = _loc5_;
            _loc6_ += _loc4_;
            _loc3_.addEventListener("mouseDown",this.onCardMouseDown);
            this._cards.push(_loc3_);
            this._cardIcons.unshift(new CardIconView(AssetsURL.getIconUrl(ResourceManager.getIns().getResourceByID(_loc3_.config.resourcesId).icon1),null,AssetsURL.getIconUrl("card/test.png")));
            _loc3_.mc.mc_icon.addChild(this._cardIcons[0]);
            _loc3_.addEventListener("mouseOver",onOver);
            _loc7_++;
         }
         _totalPage = Math.ceil(this.data.data.length / 8);
         updateBtn();
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().ShowObjectTips(param1.currentTarget.mc["cardItemVo"],param1.currentTarget as DisplayObject);
      }
      
      public function UpdateUseCardNum(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:CbwCard = null;
         _loc4_ = 0;
         while(_loc4_ < this._cards.length)
         {
            _loc2_ = this._cards[_loc4_];
            if(_loc2_)
            {
               if(param1.hasOwnProperty(_loc2_.data.entityId) == false)
               {
                  param1[_loc2_.data.entityId] = 0;
               }
               for(var _loc3_:String in param1)
               {
                  if(_loc2_.data.entityId == _loc3_)
                  {
                     _loc2_.UpdateTextByUse(param1[_loc3_]);
                  }
               }
            }
            _loc4_++;
         }
      }
      
      protected function onCardMouseDown(param1:MouseEvent) : void
      {
         var _loc3_:CbwCardCopy = null;
         var _loc2_:CbwCard = param1.currentTarget as CbwCard;
         if(_loc2_.mouseEnabled == false)
         {
            return;
         }
         var _loc5_:Class = ass.getClass("ptemp") as Class;
         _loc3_ = new CbwCardCopy(_loc5_,_loc2_.data);
         var _loc4_:Point = _loc2_.localToGlobal(new Point());
         _loc4_ = this.parent.globalToLocal(_loc4_);
         _loc3_.SetDragPoint(_loc4_);
         _loc3_.startDrag();
         _loc3_.x = _loc4_.x;
         _loc3_.y = _loc4_.y;
         this._cardIcons.unshift(new CardIconView(AssetsURL.getIconUrl(ResourceManager.getIns().getResourceByID(_loc3_.config.resourcesId).icon1),null,AssetsURL.getIconUrl("card/test.png")));
         _loc3_.mc.mc_icon.addChild(this._cardIcons[0]);
         this.parent.addChild(_loc3_);
         GameFrame.stage.addEventListener("mouseUp",this.onMouseUP);
         GameFrame.stage.addEventListener("releaseOutside",this.onMouseReleaseOut);
         this._currentDrag = _loc3_;
      }
      
      protected function onMouseReleaseOut(param1:MouseEvent) : void
      {
         if(_currentDrag)
         {
            this._currentDrag.stopDrag();
            this.checkCard();
         }
         this.removeStageEvents();
      }
      
      private function checkCard() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:DisplayObject = ApplicationFacade.getInstance().retrieveMediator("CbwEditerViewerMediator").getViewComponent().gotoCardBound(this._currentDrag,"tool");
         if(_loc2_ && this._currentDrag.cardType != _loc2_["cardType"])
         {
            if(_loc2_["cardType"] == 3 && this._currentDrag.cardType != 3 || _loc2_["cardType"] == 2 && this._currentDrag.cardType == 3)
            {
               _loc2_ = null;
            }
         }
         if(_loc2_)
         {
            _loc1_ = Boolean(ApplicationFacade.getInstance().retrieveMediator("CbwEditerViewerMediator").getViewComponent().getCanPutByWaveToken(_loc2_,this._currentDrag.config.token));
            if(!_loc1_)
            {
               _loc2_ = null;
            }
         }
         if(_loc2_)
         {
            ApplicationFacade.getInstance().retrieveMediator("CbwEditerViewerMediator").getViewComponent().addCardToKuan(_loc2_,this._currentDrag,null,"tool");
         }
         else
         {
            this._currentDrag.mouseEnabled = this._currentDrag.mouseChildren = false;
            ToBack(this._currentDrag,this._currentDrag.p);
         }
         this._currentDrag = null;
      }
      
      private function ToBack(param1:Object, param2:Object) : void
      {
         var drager:Object = param1;
         var p:Object = param2;
         TweenLite.to(drager,0.4,{
            "x":p.x,
            "y":p.y,
            "ease":Expo.easeOut,
            "onComplete":function():void
            {
               drager.Destroy();
            }
         });
      }
      
      protected function onMouseUP(param1:MouseEvent) : void
      {
         if(_currentDrag)
         {
            this._currentDrag.stopDrag();
            this.checkCard();
         }
         this.removeStageEvents();
      }
      
      private function removeStageEvents() : void
      {
         GameFrame.stage.removeEventListener("mouseUp",this.onMouseUP);
         GameFrame.stage.removeEventListener("releaseOutside",this.onMouseReleaseOut);
      }
      
      override public function Destroy() : void
      {
         var _loc3_:int = 0;
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._cards.length)
         {
            _loc1_ = this._cards[_loc3_];
            if(_loc1_)
            {
               _loc1_.removeEventListener("mouseDown",this.onCardMouseDown);
            }
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _cardIcons.length)
         {
            _cardIcons[_loc2_].Destroy();
            _loc2_++;
         }
         this.removeStageEvents();
         super.Destroy();
      }
   }
}

