package modules.shopMore
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ShopMoreVo;
   import modules.shop.ShopModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class ShopMoreModule extends ShopModule
   {
      
      private var tabbarMc:McTabBar;
      
      private var mcBtn:McButton;
      
      public function ShopMoreModule()
      {
         super();
      }
      
      override protected function initView() : void
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:TextField = null;
         tabbarMc = this.getMcTabBar(["left1","left2","left3","left4"]);
         tabbarMc.tabbarIndex = 0;
         var _loc2_:Array = ["更\n多\n商\n店"];
         _loc4_ = 3;
         while(_loc4_ >= 1)
         {
            _loc2_.unshift(Unify.vo(_loc4_,"ShopMore").shopName);
            _loc4_--;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc1_ = tabbarMc.buttonmcs[_loc4_];
            _loc3_ = TextManager.createTextMultiline(11,14,29,74,16,5251584,false,0,-2);
            _loc1_.addChild(_loc3_);
            _loc3_.text = _loc2_[_loc4_];
            _loc4_++;
         }
         tabbarMc.removeMcItem(3);
         mcBtn = this.createMcButton("left4");
         mcBtn.buttonmc.visible = false;
         mcBtn.buttonmc.mouseEnabled = false;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbarMc.tabbarIndex + 1;
         var _loc3_:ShopMoreVo = Unify.vo(_loc2_,"ShopMore");
         this.newDispatchEvent("change",_loc3_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:ShopMoreVo = Unify.vo(4,"ShopMore");
         this.newDispatchEvent("change",_loc2_);
      }
      
      public function hideButtons() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = tabbarMc.buttonmcs[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
         this.getMc("lineMc").visible = false;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

