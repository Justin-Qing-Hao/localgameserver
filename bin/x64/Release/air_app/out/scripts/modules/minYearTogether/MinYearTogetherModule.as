package modules.minYearTogether
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.minYearTogether.model.MYTProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MinYearTogetherModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public var container:MovieClip;
      
      public function MinYearTogetherModule()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "minYearTogether";
         mainPanel = addMovieClipAt("mainPanel");
         container = mainPanel.container;
         this.createTitleText(340,525,300,Unify.getEndTime(MYTProxy.help),0,"center",18,16772020,true,7536640);
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc4_:TextField = null;
         super.render();
         var _loc3_:Array = ["生日贺卡","周年礼包","GM乱斗","集字有礼","周年特惠"];
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc1_ = this.addMovieClip("leftBtn");
            _loc4_ = this.createTextField(-60,-17,120,33,"center",25);
            _loc4_.text = _loc3_[_loc5_];
            _loc1_.addChild(_loc4_);
            _loc2_.push(_loc1_);
            _loc5_++;
         }
         Unify.displayRank(_loc2_,1,5,5,147,150);
         tabbar = this.getMcTabBar(_loc2_,null);
         tabbar.tabbarIndex = 0;
         this.updateRedPoint();
      }
      
      public function updateRedPoint() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Sprite = null;
         var _loc3_:Array = tabbar.buttonmcs;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.red)
            {
               _loc2_.removeChild(_loc2_.red);
               _loc2_.red = null;
            }
            _loc1_ = Unify.redSprite2;
            _loc1_.x = -60;
            _loc1_.y = -16;
            if(_loc4_ == 0 && MYTProxy.redPoint1 || _loc4_ == 1 && MYTProxy.redPoint2 || _loc4_ == 2 && MYTProxy.redPoint3 || _loc4_ == 3 && MYTProxy.redPoint4)
            {
               _loc2_.red = _loc1_;
               _loc2_.addChild(_loc2_.red);
            }
            _loc4_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

