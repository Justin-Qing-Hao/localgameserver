package modules.personalShow
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PersonalShowManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.personalShow.model.PSDataManager;
   import modules.personalShow.view.PSBasicView;
   import modules.personalShow.view.PSBossCardView;
   import modules.personalShow.view.PSCyclicTriaView;
   import modules.personalShow.view.PSFaBaoView;
   import modules.personalShow.view.PSFairyView;
   import modules.personalShow.view.PSFreeMazeView;
   import modules.personalShow.view.PSPetView;
   import modules.personalShow.view.PSPhotoView;
   import modules.personalShow.view.PSTitleView;
   import modules.personalShow.view.PSWardRobeView;
   import modules.personalShow.view.PSWeaponSpiritView;
   import modules.personalShow.view.PSWingView;
   import modules.utils.Unify;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class PersonalShowModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var container:Sprite;
      
      private var views:Array = [];
      
      private var txtLike:TextField;
      
      public var uid:Number;
      
      public var index:Number;
      
      private var toggle:McMoreButton;
      
      private var arrowTabbar:McTabBar;
      
      private var btnContent:MovieClip;
      
      public function PersonalShowModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.container = new Sprite();
         mainPanel.addChildAt(this.container,3);
         btnContent = this.getMc("btnContent");
         var _loc1_:Array = [];
         views.push(new PSTitleView());
         views.push(new PSWingView());
         views.push(new PSFaBaoView());
         views.push(new PSFairyView());
         views.push(new PSPetView());
         views.push(new PSWeaponSpiritView());
         views.push(new PSWardRobeView());
         views.push(new PSPhotoView());
         views.push(new PSCyclicTriaView());
         views.push(new PSBossCardView());
         views.push(new PSFreeMazeView());
         _loc3_ = 0;
         while(_loc3_ < views.length)
         {
            _loc1_.push(views[_loc3_].name);
            _loc3_++;
         }
         PersonalShowManager.getIns().personShowCount = _loc1_.length;
         this.tabbar = this.getMcTabBarNew(_loc1_);
         var _loc2_:Vector.<BasicButton> = this.tabbar.getButtons();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc2_[_loc3_].btnData = views[_loc3_].key;
            _loc3_++;
         }
         this.txtLike = this.createTitleText(112,540,110,"0",0,"left");
         this.help = new BasicHelp(this.mainPanel);
         toggle = this.createMcMoreButton("toggle");
         arrowTabbar = this.getMcTabBar(["btn_remove","btn_add"]);
         arrowTabbar.tabbarIndex = 0;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         toggle.currentPage = 1 - toggle.currentPage;
         var _loc2_:int = this.tabbar.tabbarIndex;
         var _loc3_:Array = PSDataManager.getIns().hideList;
         var _loc4_:int = _loc3_.indexOf(_loc2_);
         if(toggle.currentPage == 1)
         {
            if(_loc4_ == -1)
            {
               _loc3_.push(_loc2_);
            }
         }
         else if(_loc4_ >= 0)
         {
            _loc3_.splice(_loc4_,1);
         }
         PSDataManager.getIns().hideList = _loc3_;
         this.newDispatchEvent("change",{"hideList":_loc3_});
      }
      
      public function setUid(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Vector.<BasicButton> = undefined;
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         this.uid = param1;
         if(!Unify.uidIsMySelf(param1))
         {
            toggle.visible = false;
            _loc2_ = PSDataManager.getIns().hideList;
            if(views.length == _loc2_.length)
            {
               this.alert(0,"该玩家设置个人展览不对外开放");
               Unify.sendNotification("CLOSE_PERSON_SHOW");
               return;
            }
            if(_loc2_.length > 0)
            {
               _loc3_ = this.tabbar.getButtons();
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  if(_loc2_.indexOf(_loc6_) >= 0)
                  {
                     _loc3_[_loc6_].buttonmc.visible = false;
                  }
                  _loc6_++;
               }
               _loc5_ = [];
               _loc4_ = -1;
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  if(_loc3_[_loc6_].buttonmc.visible)
                  {
                     _loc5_.push(_loc3_[_loc6_].buttonmc);
                     _loc4_ = _loc6_;
                     _loc4_ == -1 && _loc4_;
                  }
                  _loc6_++;
               }
               if(_loc5_.length <= 9)
               {
                  Unify.hide(arrowTabbar.buttonmcs);
               }
               Unify.displayRank(_loc5_,_loc5_.length,3,0);
               this.tabbar.tabbarIndex = _loc4_;
            }
         }
         this.updateCriticis();
      }
      
      public function getMcTabBarNew(param1:Array, param2:MovieClip = null) : McTabBar
      {
         var _loc8_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc7_:TextField = null;
         var _loc3_:McButton = null;
         var _loc6_:McTabBar = new McTabBar();
         var _loc5_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc4_ = this.getMovieClip("btnItem");
            _loc7_ = this.createTitleText(0,5,78,param1[_loc8_],0,"center",16);
            _loc4_.addChild(_loc7_);
            btnContent.addChild(_loc4_);
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            _loc6_.addMcItem(_loc3_);
            _loc5_.push(_loc4_);
            _loc8_++;
         }
         Unify.displayRank(_loc5_,param1.length,3,0);
         _loc6_.newAddEventListener("change",onTabbarChange);
         return _loc6_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc5_:Vector.<BasicButton> = undefined;
         var _loc9_:int = 0;
         var _loc4_:BasicButton = null;
         var _loc8_:int = 0;
         var _loc6_:McTabBar = param1.currentTarget as McTabBar;
         if(_loc6_ == arrowTabbar)
         {
            _loc5_ = arrowTabbar.getButtons();
            _loc9_ = 0;
            while(_loc9_ < _loc5_.length)
            {
               _loc4_ = _loc5_[_loc9_];
               _loc4_.buttonIsEnabled(_loc9_ != _loc6_.tabbarIndex);
               _loc4_.buttonmc.gotoAndStop(1);
               _loc9_++;
            }
            _loc8_ = _loc6_.tabbarIndex == 0 ? 100 : 844 - btnContent.width;
            TweenMax.to(btnContent,0.1,{"x":_loc8_});
            return;
         }
         this.container.removeChildren();
         var _loc2_:int = tabbar.tabbarIndex;
         var _loc7_:PSBasicView = this.views[_loc2_];
         _loc7_.setData(_loc2_);
         this.container.addChild(_loc7_);
         var _loc3_:Array = PSDataManager.getIns().hideList;
         toggle.currentPage = _loc3_.indexOf(_loc2_) >= 0 ? 1 : 0;
      }
      
      public function initTabbar() : void
      {
         this.tabbar.tabbarIndex = 0;
      }
      
      public function updateCriticis() : void
      {
         this.txtLike.text = "点赞：" + PersonalShowManager.getIns().getCriticis(uid,"like");
         var _loc2_:int = int(EveryDaySetting.getIns().criticise.cnt || 0);
         var _loc1_:int = CommonConfig.criticiseMaxCnt - _loc2_;
         if(_loc1_ <= 0)
         {
            this.buttonIsGray(this.getBtn("btn_like"),true);
         }
         else
         {
            this.help.tip.removeEvent("btn_like");
            this.help.tip.addDisplayEvent("btn_like",0,Unify.tip(618,_loc1_));
         }
      }
      
      public function get addText() : TextField
      {
         return this.createTitleText(80,530,38,"+1",0,"center",20);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PSBasicView = null;
         if(views)
         {
            _loc2_ = 0;
            while(_loc2_ < views.length)
            {
               _loc1_ = views[_loc2_];
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            views = null;
         }
         super.dispose();
      }
   }
}

