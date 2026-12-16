package modules.basic
{
   import models.vo.players.ItemVo;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class BasicBagView extends BasicViewNumPage
   {
      
      protected var itemVos:Array;
      
      public function BasicBagView()
      {
         super();
      }
      
      public function createBag(param1:int, param2:int) : void
      {
         this.onePageNum = param1;
         propMessage = createPropBodyMessage(0,0,param1,param2,5,5);
      }
      
      public function setItemVosAndPos(param1:Array, param2:int, param3:int) : void
      {
         this.itemVos = param1;
         this.total = param1.length;
         this.createNumPageBar(this.total,param2,param3);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = null;
         removePropBodyAll(propMessage);
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = itemVos[_loc5_ + onePageNum * param1];
            if(_loc3_)
            {
               _loc2_ = propMessage.propBodys[_loc4_++];
               _loc2_.addPropByItemVo(_loc3_);
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            TipsManager.getIns().removeTips();
            this.newDispatchEvent("event-click",_loc2_.prop.itemVo);
            if(_loc2_.prop)
            {
               this.clickProp(_loc2_.prop.itemVo);
            }
         }
      }
      
      protected function clickProp(param1:ItemVo) : void
      {
      }
      
      public function removeItemVo(param1:ItemVo) : void
      {
         var _loc2_:int = this.itemVos.indexOf(param1);
         if(_loc2_ >= 0)
         {
            this.itemVos.splice(_loc2_,1);
            this.updateViewer(recordPage);
         }
      }
      
      public function addItemVo(param1:ItemVo) : void
      {
         var _loc2_:int = this.itemVos.indexOf(param1);
         if(_loc2_ == -1)
         {
            this.itemVos.push(param1);
            this.updateViewer(recordPage);
         }
      }
      
      public function updateCurrPage(param1:int) : void
      {
         numPagebar.tabbarIndex = param1;
      }
      
      public function get currPage() : int
      {
         return recordPage;
      }
      
      public function clear() : void
      {
         removePropBodyAll(propMessage);
      }
   }
}

