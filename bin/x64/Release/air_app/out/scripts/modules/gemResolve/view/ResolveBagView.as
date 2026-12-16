package modules.gemResolve.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class ResolveBagView extends BasicViewNumPage
   {
      
      private var items:Array;
      
      private var itemId:int = 0;
      
      private var type:String;
      
      public var count:int = 0;
      
      public function ResolveBagView(param1:String = "RESOLVE_GEM_MEDIATOR")
      {
         this.type = param1;
         super();
      }
      
      override protected function render() : void
      {
         onePageNum = 15;
         update();
         propMessage = createPropBodyMessage(531,133,onePageNum,3,5,5);
         createNumPageBar(items.length,630,460);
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
            if(_loc4_ < items.length)
            {
               _loc3_ = items[_loc4_];
               _loc2_ = propMessage.propBodys[_loc5_];
               _loc2_.addPropByItemVo(_loc3_);
               _loc2_.addFenShu(String(_loc3_.count));
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
         count = 0;
         this.newDispatchEvent("change");
      }
      
      public function update() : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:ItemVo = null;
         var _loc1_:int = 0;
         items = [];
         var _loc4_:BagModelManager = BagModelManager.getIns();
         _loc4_.type = "item common";
         _loc4_.iterator.reset();
         if(type == "RESOLVE_GEM_MEDIATOR")
         {
            _loc3_ = 1;
         }
         else if(type == "RESOLVE_HALOITEM_MEDIATOR")
         {
            _loc3_ = 1046;
         }
         else if(type == "RESOLVE_SECRETTEM_MEDIATOR")
         {
            _loc3_ = 1049;
         }
         while(_loc4_.iterator.hasNext())
         {
            _loc2_ = _loc4_.iterator.next() as ItemVo;
            if(ItemVoManager.getIns().hasConfigVoById(_loc2_.id))
            {
               if(_loc3_ == 1)
               {
                  _loc1_ = int(ItemVoManager.getIns().getConfigVoById(_loc2_.id).propSubType);
                  if(_loc1_ == _loc3_)
                  {
                     items.push(_loc2_);
                  }
               }
               else if(_loc3_ == 1046)
               {
                  _loc1_ = int(ItemVoManager.getIns().getConfigVoById(_loc2_.id).propType);
                  if(_loc1_ == _loc3_)
                  {
                     if(Unify.hasVo(_loc2_.id,"HaloItemResolve"))
                     {
                        items.push(_loc2_);
                     }
                  }
               }
               else
               {
                  var _loc5_:Number = _loc3_;
                  if(1049 === _loc5_)
                  {
                     _loc1_ = int(ItemVoManager.getIns().getConfigVoById(_loc2_.id).propType);
                     if(_loc1_ == _loc3_)
                     {
                        items.push(_loc2_);
                     }
                  }
               }
            }
         }
      }
      
      public function refresh() : void
      {
         updateViewer(recordPage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
         else if(_loc2_.prop)
         {
            if(itemId != _loc2_.prop.ID)
            {
               refresh();
               itemId = _loc2_.prop.ID;
            }
            _loc3_ = _loc2_.prop.itemVo;
            this.newDispatchEvent("event-click",_loc3_.clone,_loc3_.count);
         }
      }
      
      override public function dispose() : void
      {
         items = null;
         super.dispose();
      }
   }
}

