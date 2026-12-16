package modules.freeMaze.view.game
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class Backpack extends BasicViewNumPage
   {
      
      protected var tabbar:McTabBar;
      
      protected var bm:BagVO;
      
      public var callBack:Function;
      
      public function Backpack()
      {
         this.moduleName = "freeMaze";
         super();
      }
      
      override protected function initialization() : void
      {
      }
      
      protected function onClose(param1:MouseEvent = null) : void
      {
         this.removeFromParent();
         TipsManager.getIns().removeTips();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            bm = BagModelManager.getIns().commonItems;
         }
         else
         {
            bm = BagModelManager.getIns().useItems;
         }
         _loc2_ = bm.itemMax;
         _loc2_ = _loc2_ > CommonConfig.packMaxNum ? CommonConfig.packMaxNum : _loc2_;
         createNumPageBar(_loc2_,490,437);
         this.updateViewer(0);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = null;
         removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + onePageNum * param1;
            _loc3_ = bm.getItemVoIndex(_loc4_);
            _loc2_ = propMessage.propBodys[_loc5_];
            if(_loc3_)
            {
               _loc2_.addPropByItemVo(_loc3_);
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         super.onMousePropHandler(param1);
         if(_loc2_.prop && param1.type == "click")
         {
            if(Boolean(this.callBack))
            {
               this.callBack({"id":_loc2_.prop.ID});
               this.onClose();
            }
         }
      }
   }
}

