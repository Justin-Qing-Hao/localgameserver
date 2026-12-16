package modules.fashion.view
{
   import com.ywxgame.models.manager.TipsStageMove;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class FashionResolveView extends FashionCompoundView
   {
      
      private var propBody:PropBody;
      
      private var btnSubmit:SimpleButton;
      
      private var txtBottom:TextField;
      
      private var targetPropMessage:PropMessage;
      
      private var itemCurrs:Array = [];
      
      public function FashionResolveView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "resolvePanel";
      }
      
      override protected function createView() : void
      {
         var _loc1_:int = 0;
         txtBottom = TextManager.createTextMultiline(160,485,390,55,16,15553536);
         this.addChild(txtBottom);
         txtBottom.text = ItemVoManager.getIns().getTipsContentById(426);
         targetPropMessage = createPropBodyMessage(320,344,1,1,85);
         propBody = targetPropMessage.propBodys[0];
         propBody.addEquipName("道具");
         onePageNum = 8;
         propMessage = createPropBodyMessage(215,130,onePageNum,4,13,5);
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].addEquipName("时装");
            _loc1_++;
         }
         btnSubmit = getBtn("btnSubmit");
      }
      
      override protected function onChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
         clearReturnData();
      }
      
      protected function updatePropMessage() : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc1_:int = 0;
         removePropBodyAll(targetPropMessage);
         var _loc5_:int = 101020001;
         var _loc2_:int = 0;
         itemCurrs.length = 0;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            if(_loc3_.hasProp)
            {
               _loc4_ = _loc3_.prop.itemVo;
               _loc1_ = _loc4_.exp;
               _loc2_ += Math.floor(_loc1_ / _loc3_.prop.fashionVo.resolveRatio);
               itemCurrs.push(_loc4_.entityId);
            }
            _loc6_++;
         }
         if(_loc2_ > 0)
         {
            targetPropMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc5_,_loc2_));
            addPropBodyEvent(targetPropMessage);
         }
      }
      
      override public function update() : void
      {
         removePropBodyAll(targetPropMessage);
         removePropBodyAll(propMessage);
      }
      
      override public function set itemVo(param1:ItemVo) : void
      {
         addPropToPropMessage(param1);
         updatePropMessage();
      }
      
      override protected function setExp(param1:ItemVo, param2:int) : void
      {
      }
      
      override public function clearReturnData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            removePropBodyAll(targetPropMessage);
            itemCurrs.length = 0;
            if(propMessage)
            {
               _loc2_ = 0;
               while(_loc2_ < onePageNum)
               {
                  _loc1_ = propMessage.propBodys[_loc2_];
                  if(_loc1_.prop)
                  {
                     this.newDispatchEvent("event-click",_loc1_.prop.itemVo);
                  }
                  _loc2_++;
               }
               removePropBodyAll(propMessage);
            }
         }
      }
      
      override public function clearData() : void
      {
         clearReturnData();
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         updatePropMessage();
      }
      
      override public function get hasParam() : Boolean
      {
         if(itemCurrs.length == 0)
         {
            alert(0,"请先放上时装");
            return false;
         }
         return true;
      }
      
      override public function get param() : Object
      {
         return {"entityIds":itemCurrs};
      }
      
      override public function dispose() : void
      {
         TipsStageMove.getIns().dispose();
         super.dispose();
      }
   }
}

