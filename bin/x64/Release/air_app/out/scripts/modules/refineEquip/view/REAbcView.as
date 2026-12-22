package modules.refineEquip.view
{
   import com.ywxgame.face.IItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;

   public class REAbcView extends BasicView implements IItemVo
   {

      protected var _itemVo:ItemVo;

      protected var onePageNum:int;

      protected var targetPropNum:int = 0;

      public function REAbcView()
      {
         super();
      }

      public function get itemVo() : ItemVo
      {
         return _itemVo;
      }

      public function set itemVo(param1:ItemVo) : void
      {
         _itemVo = param1;
         showProp();
      }

      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            _loc2_.removeEvent();
            if(_loc2_.icon)
            {
               _loc2_.icon.visible = true;
            }
            _loc2_.newRemoveEventListener("click",onMousePropHandler);
            _loc2_.newRemoveEventListener("mouseOver",onMousePropHandler);
            _loc4_++;
         }
         param1.removePropAll();
      }

      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            _loc3_ = _loc2_.prop.itemVo;
            if(_loc3_.tempPos != -1)
            {
               TipsManager.getIns().removeTips();
               sendItem(_loc2_);
            }
         }
      }

      protected function sendItem(param1:PropBody) : void
      {
         var _loc2_:ItemVo = param1.prop.itemVo;
         this.newDispatchEvent("event-click",_loc2_);
      }

      protected function showProp() : void
      {
      }

      public function updateView() : void
      {
      }

      public function get targetPropId() : int
      {
         return 0;
      }

      public function get targetIdNum() : Object
      {
         return {
            "id":targetPropId,
            "num":targetPropNum
         };
      }

      public function get param() : Object
      {
         return {};
      }

      public function buyCallBack() : void
      {
         this.showProp();
      }
   }
}
