package modules.petEquip
{
   import flash.display.MovieClip;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PetEquipModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var leftTabbar:McTabBar;
      
      public var itemVos:Array;
      
      public function PetEquipModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
      }
      
      public function initTabbar() : void
      {
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      public function initLeftTabbar(param1:Array, param2:ItemVo) : void
      {
         var _loc8_:int = 0;
         var _loc7_:ItemVo = null;
         var _loc5_:MovieClip = null;
         itemVos = param1;
         var _loc4_:Array = [];
         var _loc6_:Array = ["armet","glove","armour","caliga"];
         var _loc3_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < itemVos.length)
         {
            _loc7_ = itemVos[_loc8_];
            _loc5_ = this.addMovieClip("leftBtn");
            _loc5_.label.gotoAndStop(_loc6_.indexOf(_loc7_.part) + 1);
            _loc4_.push(_loc5_);
            if(_loc7_.entityId == param2.entityId)
            {
               _loc3_ = _loc8_;
            }
            _loc8_++;
         }
         Unify.displayRank(_loc4_,1,1,1,168,129);
         leftTabbar = getMcTabBar(_loc4_,mainPanel);
         leftTabbar.tabbarIndex = _loc3_;
      }
      
      public function updateItemVo(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         if(!itemVos)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < itemVos.length)
         {
            _loc2_ = itemVos[_loc3_];
            if(_loc2_.entityId == param1.entityId)
            {
               itemVos[_loc3_] = param1;
            }
            _loc3_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = null;
         if(param1.currentTarget == tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
         }
         else
         {
            _loc2_ = itemVos[leftTabbar.tabbarIndex];
            this.newDispatchEvent("update",_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         tabbar.dispose();
         tabbar = null;
         super.dispose();
      }
   }
}

