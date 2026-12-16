package modules.changeStrong.view
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.CSManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.AssetName;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.changeStrong.utils.CSExpManager;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class ACSBasicView extends BasicViewNumPage
   {
      
      public var datas:Array = [];
      
      protected var leftItems:Array = [];
      
      protected var rightItems:Array = [];
      
      protected var progress:McProgressBar;
      
      protected var txtProgress:TextField;
      
      protected var scoreIcon:MovieClip;
      
      protected var txtTitle:TextField;
      
      protected var prevNext:MovieClip;
      
      protected var currLeftItem:LeftItem;
      
      protected var light:MovieClip;
      
      protected var showVo:StrongerShowVo;
      
      public function ACSBasicView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         if(CSExpManager.getIns().hasMain)
         {
            this.moduleName = "changeStrong";
            this.mainPanel = this.addMovieClip("changeItem");
            this.onePageNum = 4;
            propMessage = this.createPropBodyMessage(664,180,10,10,2,0);
            Unify.hide(propMessage.array);
            this.initView();
         }
         this.initData();
      }
      
      protected function initView() : void
      {
         var _loc3_:int = 0;
         var _loc2_:LeftItem = null;
         var _loc1_:RightItem = null;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = new LeftItem(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClickLeft);
            this.addChild(_loc2_);
            leftItems.push(_loc2_);
            _loc1_ = new RightItem(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClickRight);
            this.addChild(_loc1_);
            rightItems.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(leftItems,1,0,10,131,179);
         Unify.displayRank(rightItems,1,0,1,543,305);
         this.progress = this.getMcProgress(this.getMc("progress"));
         scoreIcon = this.getMc("scoreIcon");
         txtTitle = this.createTextField(153,110,70,23,"left");
         txtProgress = this.createTextField(303,135,35,21,"center",14);
         this.prevNext = this.getMc("prevNext");
         this.prevNext.visible = false;
         this.prevNext.btn_prev.addEventListener("click",onPrevNext);
         this.prevNext.btn_next.addEventListener("click",onPrevNext);
         progress.progressmc.addEventListener("mouseOver",onTip);
         this.light = MaterialManager.getIns().getMovieClip("selectLight");
         this.light.gotoAndStop(1);
         this.light.visible = false;
         this.propMessage.addChild(this.light);
         this.setNoMouseEvent(this.light);
         this.getBtn("btn_openModule").addEventListener("click",openModule);
         this.hide("btn_openModule");
      }
      
      protected function onTip(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(String(progress.dataObj),progress.progressmc);
      }
      
      protected function openModule(param1:MouseEvent) : void
      {
         if(AssetName[showVo.openModule])
         {
            Unify.openModule(showVo.openModule,showVo.openModuleParam,true);
         }
         else
         {
            this.alert(0,"无法前往" + showVo.openModule);
         }
      }
      
      protected function onClickLeft(param1:MoonEvent) : void
      {
      }
      
      protected function onClickRight(param1:MoonEvent) : void
      {
      }
      
      protected function initData() : void
      {
      }
      
      protected function createNumPage(param1:int) : void
      {
         if(CSExpManager.getIns().hasMain)
         {
            CSExpManager.getIns().setTotal({
               "progress":progress,
               "txt":txtProgress,
               "scoreIcon":scoreIcon,
               "thisObj":this
            });
            createNumPageBar(param1,330,498);
         }
      }
      
      protected function setShowVo(param1:StrongerShowVo) : void
      {
         this.showVo = param1;
         this.getBtn("btn_openModule").visible = !!param1;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:LeftItem = null;
         Unify.hide(leftItems);
         Unify.hide(rightItems);
         Unify.hide(propMessage.array);
         Unify.hide(light);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            if(_loc4_ < total)
            {
               _loc3_ = datas[_loc4_];
               _loc2_ = leftItems[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_);
               _loc2_.setVo(_loc4_);
            }
            _loc5_++;
         }
         txtTitle.text = _loc2_.param.vo.title;
         currLeftItem = leftItems[0];
         currLeftItem.isAutoClick = true;
         currLeftItem.clickHandler();
      }
      
      public function hideRight() : void
      {
         this.prevNext.visible = false;
         this.light.visible = false;
         Unify.hide(propMessage.array);
         Unify.hide(rightItems);
         this.hide("btn_openModule");
      }
      
      protected function onPrevNext(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 194;
         this.buttonIsGray(this.prevNext.btn_next,false);
         this.buttonIsGray(this.prevNext.btn_prev,false);
         this.light.visible = false;
         if(param1.target == this.prevNext.btn_next)
         {
            _loc2_ = this.propMessage.x - _loc3_;
            this.buttonIsGray(this.prevNext.btn_next,true);
         }
         else if(param1.target == this.prevNext.btn_prev)
         {
            _loc2_ = this.propMessage.x + _loc3_;
            this.buttonIsGray(this.prevNext.btn_prev,true);
         }
         TweenMax.to(this.propMessage,0.2,{"x":_loc2_});
      }
      
      protected function updateRightTop(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:ConsumeVo = null;
         var _loc2_:PropBody = null;
         Unify.hide(propMessage.array);
         this.removePropBodyAll(propMessage);
         var _loc4_:int = 0;
         var _loc5_:int = int(param1.consumeVos.length);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = param1.consumeVos[_loc6_];
            if(_loc3_.type == "item")
            {
               _loc2_ = propMessage.propBodys[_loc4_];
               _loc2_.addPropByItemVo(new ItemVo(_loc3_.id,0));
               _loc2_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
               _loc4_++;
            }
            else if(_loc3_.type == "spirit")
            {
               _loc2_ = propMessage.propBodys[_loc4_];
               _loc2_.addPropByItemVo(new ItemVo(101000002,0));
               _loc4_++;
            }
            _loc6_++;
         }
         if(_loc4_ > 0)
         {
            this.propMessage.x = 664;
            this.propMessage.y = 180;
            this.addChild(this.propMessage);
            this.propMessage.setCenterRank(_loc4_);
            this.addPropBodyEvent(propMessage);
         }
         this.prevNext.visible = _loc4_ > 4;
         if(this.prevNext.visible)
         {
            this.propMessage.x = 192;
            this.propMessage.y = 0;
            this.prevNext.canvas.addChild(this.propMessage);
            this.buttonIsGray(this.prevNext.btn_next,false);
            this.buttonIsGray(this.prevNext.btn_prev,true);
         }
         this.onClickPropHandler(this.propMessage.propBodys[0]);
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         this.light.visible = true;
         this.light.x = param1.x + 2;
         this.light.y = param1.y + 2;
         this.light.scaleX = this.light.scaleY = 0.92;
         var _loc2_:Object = CSManager.getIns().getDataById(param1.prop.ID);
         this.updateRightBottom(_loc2_);
      }
      
      protected function updateRightBottom(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:RightItem = null;
         var _loc3_:Array = Unify.objectToArray(param1.resoures);
         Unify.arraySortByParam(_loc3_,"order");
         Unify.hide(rightItems);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc4_ < rightItems.length)
            {
               _loc2_ = rightItems[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
      }
      
      protected function selectLight(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:LeftItem = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = leftItems[_loc3_];
            _loc2_.light.visible = false;
            _loc3_++;
         }
         LeftItem(param1).light.visible = true;
      }
      
      protected function cilckTip(param1:int, param2:String) : void
      {
         if(!currLeftItem.isAutoClick)
         {
            this.alert(param1,param2);
         }
      }
      
      override public function dispose() : void
      {
         progress.progressmc.removeEventListener("mouseOver",onTip);
         this.getBtn("btn_openModule").removeEventListener("click",openModule);
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.proxys.RequestProxy;
import modules.basic.BasicView;

class RightItem extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtBtn:TextField;
   
   private var data:Object;
   
   public function RightItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.initView();
   }
   
   private function initView() : void
   {
      this.mainPanel = this.addMovieClip("rightItem");
      txtTitle = this.createTextField(6,12,132,23,"left");
      txtBtn = this.createTextField(165,12,68,23,"center");
      this.getBtn("btn").addEventListener("click",onClick);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      txtTitle.text = param1.name;
      txtBtn.text = param1.btnName;
      this.getBtn("btn").visible = txtBtn.text != "-1";
      txtBtn.visible = this.getBtn("btn").visible;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc5_:Array = data.way.split("_");
      var _loc4_:String = _loc5_[0];
      var _loc2_:String = _loc5_[1];
      var _loc3_:RequestProxy = new RequestProxy();
      if(_loc4_ == "dungeon")
      {
         _loc4_ = "battle";
      }
      _loc3_.openModule(_loc4_,_loc2_,true);
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn").removeEventListener("click",onClick);
      super.dispose();
   }
}
