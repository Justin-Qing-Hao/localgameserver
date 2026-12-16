package modules.shop.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import models.vo.module.ShopHelpVo;
   import models.vo.module.ShopVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TabbarView extends BasicView
   {
      
      private var parent:ShopItemView;
      
      private var allDatas:Array;
      
      private var helpVo:ShopHelpVo;
      
      private var tabbar:McTabBar;
      
      private var data:Dictionary = new Dictionary();
      
      private var startIndex:int = 0;
      
      public function TabbarView(param1:ShopItemView)
      {
         super();
         this.parent = param1;
         this.parent.addChild(this);
         this.moduleName = this.parent.getModuleName();
      }
      
      public function setType(param1:int) : void
      {
         var _loc2_:int = param1;
         this.visible = false;
         if(Unify.hasVo(_loc2_,"ShopHelp"))
         {
            this.visible = true;
            this.helpVo = Unify.vo(_loc2_,"ShopHelp") as ShopHelpVo;
            this.initData();
            this.tabbar = this.createTabBar();
            this.tabbar.tabbarIndex = 0;
         }
      }
      
      public function setData(param1:Array) : void
      {
         this.allDatas = param1.concat();
      }
      
      private function initData() : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:ShopVo = null;
         var _loc3_:Array = helpVo.tabLabel.split(";");
         var _loc2_:int = int(this.allDatas.length);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_ = int(_loc3_[_loc7_]);
            _loc1_ = [];
            this.data[_loc5_] = _loc1_;
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc6_ = this.allDatas[_loc4_];
               if(_loc6_.tabLabel == _loc5_ || _loc5_ == 0)
               {
                  _loc1_.push(_loc6_);
               }
               _loc4_++;
            }
            _loc7_++;
         }
         startIndex = this.data[0] != null ? 0 : 1;
      }
      
      protected function createTabBar() : McTabBar
      {
         var _loc6_:int = 0;
         var _loc2_:McButton = null;
         var _loc5_:McTabBar = new McTabBar();
         var _loc1_:Array = [];
         var _loc3_:Array = this.helpVo.name.split(";");
         var _loc4_:int = int(_loc3_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = new McButton();
            _loc2_.buttonmc = this.getButtonmc(_loc3_[_loc6_]);
            _loc5_.addMcItem(_loc2_);
            this.addChild(_loc2_.buttonmc);
            _loc1_.push(_loc2_.buttonmc);
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange);
         Unify.displayRank(_loc1_,_loc4_,2,0,90,116);
         return _loc5_;
      }
      
      private function getButtonmc(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = this.getMovieClip("buttonmc");
         var _loc3_:TextField = this.createTextField(0,6,103,23);
         _loc3_.text = param1;
         _loc2_.addChild(_loc3_);
         return _loc2_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = startIndex + this.tabbar.tabbarIndex;
         var _loc3_:Array = this.data[_loc2_];
         parent.updateLabel(_loc3_);
      }
      
      public function updateIndex(param1:int) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      override public function dispose() : void
      {
         if(this.tabbar)
         {
            this.tabbar.dispose();
            this.tabbar = null;
         }
         super.dispose();
      }
   }
}

