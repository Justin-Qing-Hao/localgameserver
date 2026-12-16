package modules.utils.prop
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PropItem extends BasicView
   {
      
      public static const NAME:String = "propItem";
      
      protected var total:int = 3;
      
      protected var propType:int;
      
      protected var titleId:int;
      
      public function PropItem(param1:int, param2:int)
      {
         this.titleId = param1;
         this.propType = param2;
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = MaterialManager.getIns().getMovieClip("propPanel");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(350,283,total,total,30);
         getBtn("btn_close").addEventListener("click",onClick);
         this.createTitleText(339,248,263,"",titleId);
      }
      
      public function update() : void
      {
         var _loc4_:ItemVo = null;
         var _loc3_:int = 0;
         removePropBodyAll(propMessage);
         var _loc1_:Array = [];
         var _loc2_:BagModelManager = BagModelManager.getIns();
         _loc2_.type = "item use";
         _loc2_.iterator.reset();
         while(_loc2_.iterator.hasNext())
         {
            _loc4_ = _loc2_.iterator.next() as ItemVo;
            if(ItemVoManager.getIns().getPropPropType(_loc4_.id) == propType)
            {
               _loc1_.push(_loc4_);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < total)
         {
            if(_loc3_ < _loc1_.length)
            {
               propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_[_loc3_]);
            }
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
         else
         {
            this.newDispatchEvent("event-click",{
               "type":"propItem",
               "itemVo":_loc2_.prop.itemVo
            });
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
   }
}

