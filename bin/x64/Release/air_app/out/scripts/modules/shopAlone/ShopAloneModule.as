package modules.shopAlone
{
   import modules.BasicModule;
   import modules.shopAlone.view.BasicShopView;
   import modules.shopAlone.view.RefineShopView;
   import org.moon.event.MoonEvent;
   
   public class ShopAloneModule extends BasicModule
   {
      
      private var viewer:BasicShopView;
      
      public function ShopAloneModule()
      {
         super();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:Object = param1.localData || {};
         var _loc4_:String = _loc3_.type;
         var _loc2_:Object = _loc3_.data;
         var _loc5_:String = _loc4_;
         if("refineShop" === _loc5_)
         {
            viewer = new RefineShopView(_loc4_);
         }
         viewer.setData(_loc2_);
         this.addChild(viewer);
         viewer.newAddEventListener("event-down",onClick);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(param1.type == "event-down")
         {
            _loc2_ = "btn_close";
         }
         else
         {
            _loc2_ = "btnBuy";
         }
         this.newDispatchEvent("event-click",param1.data,_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

