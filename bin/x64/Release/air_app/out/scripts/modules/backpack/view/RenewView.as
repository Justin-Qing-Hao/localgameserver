package modules.backpack.view
{
   import flash.display.MovieClip;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McRadioGroup;
   
   public class RenewView extends BasicView
   {
      
      private var mcRadioGroup:McRadioGroup;
      
      private var num:int;
      
      private var data:Object = {};
      
      private var ybs:Array;
      
      private var itemVo:ItemVo;
      
      public function RenewView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("renewPanel");
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:String = null;
         itemVo = param1 as ItemVo;
         var _loc6_:FashionVo = ItemVoManager.getIns().getConfigVoById(itemVo.id) as FashionVo;
         var _loc4_:Array = _loc6_.renewTime.split(";");
         ybs = _loc6_.renewTicket.split(";");
         data.entityId = itemVo.entityId;
         data.renewId = 0;
         data.YB = int(ybs[data.renewId]);
         num = _loc4_.length;
         if(mcRadioGroup)
         {
            mcRadioGroup.newRemoveEventListener("change",onChange);
            mcRadioGroup.removeFromParent(true);
            mcRadioGroup = null;
         }
         mcRadioGroup = new McRadioGroup();
         _loc5_ = 0;
         while(_loc5_ < num)
         {
            if(_loc4_[_loc5_] == -1)
            {
            }
            _loc3_ = MaterialManager.getIns().getMovieClip("check_box");
            _loc2_ = changeDay(_loc4_[_loc5_]) + "（花费" + ybs[_loc5_] + "点券）";
            _loc3_.YB = ybs[_loc5_];
            mcRadioGroup.addMcCheckBox(getMcCheckBox(_loc3_,_loc2_));
            _loc5_++;
         }
         mcRadioGroup.newAddEventListener("change",onChange);
         mcRadioGroup.gad = 10;
         mcRadioGroup.barIndex = 0;
         mcRadioGroup.x = 350;
         mcRadioGroup.y = 227;
         this.addChild(mcRadioGroup);
      }
      
      private function changeDay(param1:int) : String
      {
         if(param1 == -1)
         {
            return "永久";
         }
         return param1 + "天";
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         data.renewId = int(param1.data);
         data.YB = int(ybs[data.renewId]);
      }
      
      public function get param() : Object
      {
         return {
            "entityId":itemVo.entityId,
            "i":mcRadioGroup.barIndex
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(mcRadioGroup)
         {
            mcRadioGroup = null;
         }
      }
   }
}

