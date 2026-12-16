package modules.vip
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.GiftBagVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.VIPVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class VipModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var vipLevel:MovieClip;
      
      private var vipTitle:MovieClip;
      
      private var mcProgressBar:McProgressBar;
      
      private var txtExp:TextField;
      
      private var txtNext:TextField;
      
      private var getIcon:MovieClip;
      
      private var vipIcon:MovieClip;
      
      private var vipContainer:MovieClip;
      
      private var btnGet:SimpleButton;
      
      private var iconView:IconView;
      
      private var level:int;
      
      private var mcNumberBar:McNumberBar;
      
      private var vipVo:VIPVo;
      
      public function VipModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         vipLevel = mainPanel["vipLevel"];
         vipTitle = mainPanel["vipTitle"];
         getIcon = mainPanel["getIcon"];
         vipIcon = mainPanel["vipIcon"];
         vipContainer = mainPanel["vipContainer"];
         btnGet = mainPanel["btn_get"];
         setNoMouseEvent(mainPanel["btnLight"]);
         mcProgressBar = getMcProgress(mainPanel["expmc"]);
         txtExp = createTextField(362,125,125,20,"center",14);
         txtNext = createTextField(257,155,330,25,"left",18);
         vipContainer.removeChildren();
         createProp();
         createIconView();
         createVipBtn();
         updateVip();
         updateGift();
         createMcNumberBar();
      }
      
      private function createIconView() : void
      {
         iconView = new IconView(this.moduleName);
         this.addChild(iconView);
      }
      
      private function createProp() : void
      {
         propMessage = createPropBodyMessage(360,458,5,5,5,5);
      }
      
      private function updateRedPoint() : void
      {
         var _loc7_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:Sprite = null;
         var _loc6_:int = 0;
         var _loc5_:VIPVo = null;
         var _loc1_:Sprite = null;
         var _loc2_:Array = tabbar.buttonmcs;
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc7_];
            _loc3_ = _loc4_.container;
            _loc3_.removeChildren();
            _loc6_ = _loc7_ + 1;
            if(VipModelManager.getIns().vipLevel >= _loc6_)
            {
               _loc5_ = VipModelManager.getIns().getVIPVoById(_loc6_);
               if(GiftBagManager.getIns().hasGiftById(_loc5_.vipGiftBagId) == false)
               {
                  _loc1_ = Unify.redSprite;
                  _loc3_.addChild(_loc1_);
               }
            }
            _loc7_++;
         }
      }
      
      private function updateProp() : void
      {
         var _loc7_:GiftBagVo = null;
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = tabbar.tabbarIndex + 1;
         vipTitle.gotoAndStop(_loc2_);
         if(hasGetVipGift)
         {
            _loc7_ = VipModelManager.getIns().getGiftBagVoByVipLevel(_loc2_);
            vipIcon.gotoAndStop(1);
         }
         else
         {
            _loc7_ = Unify.vo(vipVo.vipGiftBagId,"GiftBag");
            vipIcon.gotoAndStop(2);
         }
         var _loc1_:Array = Unify.getArrayByString(_loc7_.subType);
         var _loc4_:Array = Unify.getArrayByString(_loc7_.count);
         var _loc5_:int = int(_loc1_.length);
         removePropBodyAll(propMessage);
         Unify.hide(propMessage.array);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = new ItemVo();
            _loc3_.setItemIdNum(_loc1_[_loc6_],_loc4_[_loc6_]);
            propMessage.propBodys[_loc6_].visible = true;
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function updateVip() : void
      {
         var _loc1_:Object = VipModelManager.getIns().expValue;
         txtExp.text = _loc1_.text;
         mcProgressBar.value = _loc1_.value;
         vipLevel.gotoAndStop(VipModelManager.getIns().vipLevel);
         updateNextVip();
      }
      
      public function refreshVip() : void
      {
         if(mainPanel && tabbar && mcProgressBar)
         {
            updateVip();
            updateGift();
            updateRedPoint();
         }
      }

      private function updateNextVip() : void
      {
         var _loc1_:int = 0;
         if(VipModelManager.getIns().nextRemain > 0)
         {
            _loc1_ = tabbar.tabbarIndex + 1;
            if(VipModelManager.getIns().vipLevel < _loc1_)
            {
               txtNext.text = "再提升" + VipModelManager.getIns().getNextRemainByLevel(_loc1_) + "点VIP经验，可达到VIP" + _loc1_;
            }
            else
            {
               txtNext.text = "再提升" + VipModelManager.getIns().nextRemain + "点VIP经验，可达到VIP" + (int(VipModelManager.getIns().vipLevel + 1));
            }
         }
         else
         {
            txtNext.text = "VIP等级已达上限";
         }
      }
      
      private function createMcNumberBar() : void
      {
         onePageNum = 5;
         var _loc2_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(8,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.newAddEventListener("change",onChange);
         var _loc1_:int = VipModelManager.getIns().vipLevel > onePageNum ? 2 : 1;
         mcNumberBar.setCurrentPageAndUpdatePage(_loc1_);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc4_:int = int(param1.data);
         var _loc3_:int = 228;
         var _loc2_:int = _loc3_ - 54 * (8 - onePageNum);
         if(_loc4_ == 2)
         {
            TweenMax.to(vipContainer,0.5,{"y":_loc2_});
         }
         else
         {
            TweenMax.to(vipContainer,0.5,{"y":_loc3_});
         }
      }
      
      private function createVipBtn() : void
      {
         var _loc7_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc4_:Sprite = null;
         var _loc3_:McButton = null;
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < 8)
         {
            _loc1_ = getMovieClip("vipBtnmc");
            _loc6_ = _loc7_ + 1;
            if(_loc6_ > VipModelManager.getIns().vipLevel)
            {
               _loc1_.icon.gotoAndStop(_loc6_ + 10);
            }
            else
            {
               _loc1_.icon.gotoAndStop(_loc6_);
            }
            setNoMouseEvent(_loc1_.icon);
            vipContainer.addChild(_loc1_);
            _loc2_.push(_loc1_);
            _loc7_++;
         }
         Unify.displayRank(_loc2_,1,1,1,1,1);
         tabbar = new McTabBar();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_].btnBg;
            _loc4_ = new Sprite();
            _loc4_.x = _loc4_.y = 3;
            _loc5_.addChild(_loc4_);
            _loc5_.container = _loc4_;
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc5_;
            tabbar.addMcItem(_loc3_);
            _loc7_++;
         }
         tabbar.newAddEventListener("change",onTabbarChange);
         level = VipModelManager.getIns().vipLevel == 0 ? 1 : VipModelManager.getIns().vipLevel;
         tabbar.tabbarIndex = level - 1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         vipVo = VipModelManager.getIns().getVIPVoById(tabbar.tabbarIndex + 1);
         iconView.setData(vipVo);
         if(propMessage)
         {
            updateGift();
            updateNextVip();
         }
      }
      
      public function updateGift() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Boolean = false;
         updateProp();
         updateRedPoint();
         if(hasGetVipGift == false)
         {
            if(VipModelManager.getIns().vipLevel >= tabbar.tabbarIndex + 1)
            {
               btnGet.visible = true;
               getIcon.visible = false;
            }
            else
            {
               btnGet.visible = false;
               getIcon.visible = true;
               getIcon.gotoAndStop(2);
            }
         }
         else if(tabbar.tabbarIndex + 1 == VipModelManager.getIns().vipLevel)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVosByKey("VIP");
            _loc1_ = JudgmentManager.getIns().checkIsHasVipGift();
            btnGet.visible = _loc1_;
            getIcon.visible = !_loc1_;
            getIcon.gotoAndStop(1);
         }
         else
         {
            btnGet.visible = false;
            getIcon.visible = true;
            getIcon.gotoAndStop(2);
         }
      }
      
      public function get hasGetVipGift() : Boolean
      {
         return GiftBagManager.getIns().hasGiftById(vipVo.vipGiftBagId);
      }
      
      public function get currVipVo() : VIPVo
      {
         return vipVo;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import flash.display.MovieClip;
import models.managers.VipModelManager;
import models.vo.module.VIPIconVo;
import models.vo.module.VIPVo;
import modules.basic.BasicViewScroll;
import modules.utils.IconLoad;
import modules.utils.Unify;

class IconView extends BasicViewScroll implements IData, IClear
{
   
   private var vo:VIPVo;
   
   public function IconView(param1:String)
   {
      super();
      this.moduleName = param1;
      createScroll(776,234,490,210);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc8_:int = 0;
      var _loc6_:VIPIconVo = null;
      var _loc2_:MovieClip = null;
      var _loc4_:IconLoad = null;
      var _loc5_:MovieClip = null;
      clearData();
      vo = param1 as VIPVo;
      var _loc7_:Array = vo.vipIcon.split(";");
      var _loc3_:Array = [];
      _loc8_ = 0;
      while(_loc8_ < _loc7_.length)
      {
         _loc6_ = VipModelManager.getIns().getVIPIconVoById(int(_loc7_[_loc8_]));
         _loc2_ = getMovieClip("vipIcon");
         _loc4_ = new IconLoad();
         _loc4_.load(_loc4_.getIconUrl("vip/" + _loc6_.icon));
         _loc2_.addChild(_loc4_);
         setNoMouseEvent(_loc2_);
         addItem(_loc2_);
         _loc3_.push(_loc2_);
         if(_loc6_.label > 0)
         {
            _loc5_ = getMovieClip("vipLabel");
            _loc5_.gotoAndStop(_loc6_.label);
            _loc2_.addChild(_loc5_);
         }
         _loc8_++;
      }
      Unify.displayRank(_loc3_,3,5,8);
      this.createBg();
   }
   
   public function clearData() : void
   {
      container.removeChildren();
   }
}
