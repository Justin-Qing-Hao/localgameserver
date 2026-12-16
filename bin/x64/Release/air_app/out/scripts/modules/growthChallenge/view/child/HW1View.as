package modules.growthChallenge.view.child
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import com.ywxgame.models.manager.GrowthManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;
   
   public class HW1View extends BasicViewNumPage
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var items:Array = [];
      
      private var vo1s:Array = [];
      
      private var vo2s:Array = [];
      
      private var half:int = 4;
      
      private var container:Sprite;
      
      private var orgX:Number;
      
      private var lockGet2:MovieClip;
      
      private var progress:McProgressBar;
      
      private var txtLevel:TextField;
      
      private var txtShow:TextField;
      
      private var txtTime:TextField;
      
      public function HW1View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("hw1Panel");
         super.render();
         this.createLock2();
         recordPage = -1;
         this.createItem();
         this.setData();
         progress = this.getMcProgress(this.getMc("progress"));
         txtLevel = this.createTextField(280,172,48,27,"center",20,16777164);
         txtShow = this.createTextField(515,172,68,27,"center",20,16777215);
         this.createTitleText(354,146,92,"",1249,"left");
         txtTime = this.createTextField(398,207,296,25,"center",18);
         updateProgress();
         showEndTime();
      }
      
      private function showEndTime() : void
      {
         if(GrowthManager.getIns().isMaxScore && GrowthManager.getIns().gcTaskOverTime > 0)
         {
            txtTime.text = "成长挑战活动截止时间:" + DateModelManager.getIns().getFullDateTime(GrowthManager.getIns().gcTaskOverTime);
         }
         else
         {
            txtTime.text = Unify.tip(1251);
         }
      }
      
      public function updateProgress() : void
      {
         var _loc1_:Object = GrowthManager.getIns().getLevelExp();
         progress.value = _loc1_.value;
         txtLevel.text = _loc1_.level + "档";
         txtShow.text = _loc1_.show;
         var _loc2_:Boolean = false;
         if(GrowthManager.getIns().getHasMoreWelfare(2))
         {
            this.getBtn("btnBuyWelfare").visible = false;
            _loc2_ = true;
         }
         this.getMc("buyIcon").visible = _loc2_;
         this.getBtn("btnGetReward").visible = GrowthManager.getIns().hasRewardRed;
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = Unify.vos("GrowthChallengeReward");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.levelType == 1)
            {
               vo1s.push(_loc2_);
            }
            else
            {
               vo2s.push(_loc2_);
            }
            _loc3_++;
         }
         Unify.arraySortByParam(vo1s,"id");
         Unify.arraySortByParam(vo2s,"id");
         this.createMcNumberBar();
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         container = new Sprite();
         this.addChild(container);
         onePageNum = 6;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            container.addChild(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,onePageNum,10,0,0,0);
         orgX = 329;
         container.x = orgX;
         container.y = 251;
         var _loc1_:Sprite = BasicUI.getRect(container.width,container.height,0,container.x,container.y,0.5);
         this.addChild(_loc1_);
         container.mask = _loc1_;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function createMcNumberBar() : void
      {
         total = Math.floor(vo1s.length / half);
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.setTextEmpay();
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.setTotalPageUpdate(total,1);
         var _loc2_:int = GrowthManager.getIns().currLevel;
         var _loc1_:int = Math.floor(_loc2_ / half);
         _loc1_ = _loc1_ <= 1 ? 1 : _loc1_;
         mcNumberBar.setCurrentPageAndUpdatePage(_loc1_);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = mcNumberBar.currentPage - 1;
         if(recordPage == -1)
         {
            recordPage = _loc2_;
            updateViewer(recordPage);
         }
         else
         {
            this.container.removeChildren();
            if(recordPage > _loc2_)
            {
               this.moveContainer(recordPage,-half);
            }
            else
            {
               this.moveContainer(recordPage,half);
            }
            recordPage = _loc2_;
         }
      }
      
      protected function moveContainer(param1:int, param2:int) : void
      {
         var _loc16_:Array = null;
         var _loc13_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:Item = null;
         var _loc15_:Object = null;
         var _loc14_:Object = null;
         var _loc5_:int = getArrayIndex(0);
         if(param2 > 0)
         {
            _loc7_ = getArrayIndex(onePageNum + param2);
            _loc16_ = vo1s.slice(_loc5_,_loc7_);
            _loc13_ = vo2s.slice(_loc5_,_loc7_);
         }
         else
         {
            _loc5_ += param2;
            _loc7_ = getArrayIndex(onePageNum);
            _loc16_ = vo1s.slice(_loc5_,_loc7_);
            _loc13_ = vo2s.slice(_loc5_,_loc7_);
         }
         var _loc4_:Array = [];
         var _loc8_:int = int(_loc16_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc11_ = new Item(moduleName);
            _loc15_ = _loc16_[_loc9_];
            _loc14_ = _loc13_[_loc9_];
            _loc11_.setData([_loc15_,_loc14_]);
            _loc4_.push(_loc11_);
            this.container.addChild(_loc11_);
            _loc9_++;
         }
         Unify.displayRank(_loc4_,_loc8_,10,0,0,0);
         var _loc6_:Number = _loc11_.width + 10;
         var _loc12_:Number = Math.abs(param2) * _loc6_;
         var _loc3_:int = half + onePageNum;
         if(param2 > 0)
         {
            _loc12_ = container.x - _loc12_;
            if(_loc4_.length < _loc3_)
            {
               _loc12_ += _loc6_ * (_loc3_ - _loc4_.length);
            }
         }
         else
         {
            container.x = orgX - _loc12_;
            if(_loc4_.length < _loc3_)
            {
               _loc12_ -= _loc6_ * (_loc3_ - _loc4_.length);
               container.x = orgX - _loc12_;
               _loc12_ = orgX;
            }
            else
            {
               _loc12_ = orgX;
            }
         }
         var _loc10_:Number = 0.5;
         this.addCover(_loc10_);
         TweenMax.to(container,_loc10_,{
            "x":_loc12_,
            "onComplete":onComplete,
            "ease":Cubic.easeInOut
         });
      }
      
      protected function onComplete() : void
      {
         this.removeContainerChildren();
         this.container.x = orgX;
         this.update();
      }
      
      protected function removeContainerChildren() : void
      {
         var _loc1_:Item = null;
         var _loc2_:int = this.container.numChildren;
         while(this.container.numChildren > 0)
         {
            _loc1_ = this.container.getChildAt(0) as Item;
            if(_loc1_)
            {
               _loc1_.removeFromParent(true);
               _loc1_ = null;
            }
         }
         this.container.removeChildren();
      }
      
      public function update() : void
      {
         if(!mcNumberBar)
         {
            return;
         }
         updateProgress();
         updateViewer(recordPage);
         this.checkLock2();
      }
      
      private function createLock2() : void
      {
         lockGet2 = this.addMovieClip("lockGet");
         lockGet2.gotoAndStop(1);
         lockGet2.x = 280;
         lockGet2.y = 410;
         this.checkLock2();
      }
      
      private function checkLock2() : void
      {
         var _loc1_:Boolean = GrowthManager.getIns().getHasMoreWelfare(2);
         lockGet2.visible = !_loc1_;
      }
      
      override protected function getArrayIndex(param1:int) : int
      {
         return param1 + half * recordPage;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Item = null;
         var _loc5_:Object = null;
         var _loc3_:Object = null;
         var _loc7_:Array = vo1s.slice(getArrayIndex(0),getArrayIndex(onePageNum));
         var _loc4_:Array = vo2s.slice(getArrayIndex(0),getArrayIndex(onePageNum));
         if(_loc7_.length < onePageNum)
         {
            _loc7_ = vo1s.slice(vo1s.length - onePageNum,vo1s.length);
            _loc4_ = vo2s.slice(vo2s.length - onePageNum,vo2s.length);
         }
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc2_ = items[_loc6_];
            _loc5_ = _loc7_[_loc6_];
            _loc3_ = _loc4_[_loc6_];
            _loc2_.setData([_loc5_,_loc3_]);
            this.container.addChild(_loc2_);
            _loc6_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.GrowthManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.HolidayWelfareVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var total:int = 2;
   
   private var itemProps:Array = [];
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:ItemProp = null;
      mainPanel = this.addMovieClip("hw1Item");
      txt = this.createTextField(9,5,58,29,"center",22);
      _loc2_ = 0;
      while(_loc2_ < total)
      {
         _loc1_ = new ItemProp(moduleName);
         _loc1_.newAddEventListener("event-click",onClick);
         this.addChild(_loc1_);
         itemProps.push(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(itemProps,1,0,34,9,61);
   }
   
   protected function onClick(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",param1.data);
   }
   
   public function setData(param1:Array) : void
   {
      var _loc5_:int = 0;
      var _loc3_:ItemProp = null;
      var _loc6_:Object = param1[0];
      txt.text = _loc6_.level + "档";
      var _loc4_:int = GrowthManager.getIns().getBgState(_loc6_.level);
      var _loc2_:MovieClip = this.getMc("bg");
      _loc2_.gotoAndStop(_loc4_);
      if(_loc6_.level % 5 == 0)
      {
         _loc2_.gotoAndStop(_loc4_ + 2);
         txt.htmlText = TipsManager.selectColor(txt.text,"#FFFF99");
      }
      _loc5_ = 0;
      while(_loc5_ < total)
      {
         _loc3_ = itemProps[_loc5_];
         _loc3_.setData(param1[_loc5_]);
         _loc5_++;
      }
   }
}

class ItemProp extends BasicView
{
   
   private var lockGet:MovieClip;
   
   private var light:MovieClip;
   
   private var propBody:PropBody;
   
   private var vo:HolidayWelfareVo;
   
   public function ItemProp(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      propMessage = this.createPropBodyMessage(0,0,1);
      propBody = propMessage.propBodys[0];
      lockGet = this.addMovieClip("lockGet");
      light = this.addMovieClip("light");
      lockGet.gotoAndStop(1);
      var _loc1_:int = propBody.width - lockGet.width * 0.7;
      var _loc2_:int = 0 - lockGet.height * 0.4;
      lockGet.x = propBody.x + _loc1_;
      lockGet.y = propBody.y + _loc2_;
      light.x = propBody.x;
      light.y = propBody.y;
      light.visible = lockGet.visible = false;
      light.buttonMode = true;
      light.addEventListener("click",onClick);
      light.addEventListener("mouseOver",onOver);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple("点击领取",light);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:Boolean = false;
      var _loc2_:Boolean = false;
      var _loc3_:Boolean = false;
      vo = param1 as HolidayWelfareVo;
      this.removePropBodyAll(propMessage);
      this.visible = vo.type != "-1";
      if(this.visible == false)
      {
         return;
      }
      propBody.addPropByItemVo(new ItemVo(Number(vo.subType),Number(vo.count)));
      this.addPropBodyEvent(propMessage);
      var _loc4_:int = GrowthManager.getIns().getBgState(vo.level);
      lockGet.gotoAndStop(1);
      if(_loc4_ == 2)
      {
         lockGet.visible = true;
         light.visible = false;
      }
      else
      {
         _loc5_ = GrowthManager.getIns().getHasReward(vo.id);
         _loc2_ = GrowthManager.getIns().getHasMoreWelfare(vo.levelType);
         _loc3_ = GrowthManager.getIns().currLevel >= vo.level;
         if(_loc5_)
         {
            lockGet.visible = true;
            lockGet.gotoAndStop(2);
            light.visible = false;
         }
         else if(_loc2_ && _loc3_)
         {
            light.visible = true;
            lockGet.visible = false;
         }
         else
         {
            lockGet.visible = true;
            light.visible = false;
         }
      }
   }
   
   override public function dispose() : void
   {
      if(light)
      {
         light.buttonMode = true;
         light.removeEventListener("click",onClick);
         light.removeEventListener("mouseOver",onOver);
         light = null;
      }
      super.dispose();
   }
}
