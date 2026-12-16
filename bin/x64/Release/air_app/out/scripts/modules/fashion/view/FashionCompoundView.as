package modules.fashion.view
{
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IItemVo;
   import flash.text.TextField;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.fashion.utils.FashionConst;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class FashionCompoundView extends BasicView implements IData, IClear, IItemVo
   {
      
      protected var _itemVo:ItemVo;
      
      protected var onePageNum:int = 8;
      
      protected var itemCurr:FashionAItem;
      
      protected var itemBack:FashionAItem;
      
      protected var dragProp:Prop;
      
      protected var panelName:String;
      
      protected var txtValue:TextField;
      
      public function FashionCompoundView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "compoundPanel";
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip(panelName);
         super.render();
         createView();
      }
      
      protected function createView() : void
      {
         var _loc2_:TextField = createTextField(169,238,367,23,"center",16,12683621);
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(221);
         var _loc1_:TextField = TextManager.createTextMultiline(160,485,390,55,16,15553536);
         this.addChild(_loc1_);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(220);
         txtValue = createTextField(304,198,99,21,"center",14);
         propMessage = createPropBodyMessage(215,297,onePageNum,onePageNum / 2,12,6);
         itemCurr = new FashionAItem(mainPanel["prop1"]);
         itemBack = new FashionAItem(mainPanel["prop2"]);
         itemBack.isSelfRemove = false;
         addEvent();
      }
      
      protected function addEvent() : void
      {
         itemCurr.newAddEventListener("change",onChange);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         itemBack.setData(param1.data,true);
         updateByItemBack();
      }
      
      protected function updateByItemBack() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(itemBack.itemVo == null)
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
            updateTxtValue();
         }
      }
      
      public function update() : void
      {
         itemCurr.update();
         removePropBodyAll(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:ItemVo = param1 as ItemVo;
         dragProp = new Prop(_loc2_.id);
         dragProp.itemVo = _loc2_;
         dragProp.startDrag();
         dragProp.hideRenew();
         dragProp.x = this.mouseX - dragProp.width / 2;
         dragProp.y = this.mouseY - dragProp.height / 2;
         addProp();
      }
      
      protected function addProp() : void
      {
         if(FashionConst.panelName == "bodyPanel")
         {
            itemCurr.setData(dragProp.itemVo);
         }
      }
      
      protected function addPropToPropMessage(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         removePropBodyEvent(propMessage);
         _loc3_ = 0;
         while(_loc3_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            if(_loc2_.prop == null)
            {
               param1.count = 0;
               _loc2_.addPropByItemVo(param1);
               setExp(param1,1);
               break;
            }
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      public function clearData() : void
      {
         if(itemCurr)
         {
            itemCurr.clearData();
         }
         if(propMessage)
         {
            removePropBodyAll(propMessage);
         }
         updateTxtValue();
      }
      
      public function clearReturnData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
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
            if(itemBack)
            {
               itemBack.addValue = 0;
            }
            updateTxtValue();
         }
      }
      
      protected function removePropBodyEvent(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            param1.propBodys[_loc3_].removeEvent();
            param1.propBodys[_loc3_].newRemoveEventListener("click",onMousePropHandler);
            param1.propBodys[_loc3_].newRemoveEventListener("mouseOver",onMousePropHandler);
            if(param1.propBodys[_loc3_].icon)
            {
               param1.propBodys[_loc3_].icon.visible = true;
            }
            _loc3_++;
         }
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1.propBodys[_loc3_].prop)
            {
               param1.propBodys[_loc3_].addEvent();
               param1.propBodys[_loc3_].newAddEventListener("click",onMousePropHandler);
               param1.propBodys[_loc3_].newAddEventListener("mouseOver",onMousePropHandler);
               if(param1.propBodys[_loc3_].icon)
               {
                  param1.propBodys[_loc3_].icon.visible = false;
               }
            }
            _loc3_++;
         }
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
            this.newDispatchEvent("event-click",_loc2_.prop.itemVo);
            TipsManager.getIns().removeTips();
            setExp(_loc2_.prop.itemVo,-1);
            _loc2_.removeEvent();
            _loc2_.removeProp();
            if(_loc2_.icon)
            {
               _loc2_.icon.visible = true;
            }
         }
      }
      
      protected function setExp(param1:ItemVo, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:FashionVo = null;
         var _loc4_:FashionVo = null;
         var _loc3_:PropVo = null;
         if(itemBack.itemVo)
         {
            if(param1.entityId)
            {
               _loc6_ = ItemVoManager.getIns().getConfigVoById(param1.id) as FashionVo;
               _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc6_.originalFashionId) as FashionVo;
               if(itemBack.getIsNoBasic())
               {
                  _loc5_ = param1.exp - _loc4_.fashionExp;
               }
               else
               {
                  _loc5_ = param1.exp;
               }
            }
            else
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(param1.id) as PropVo;
               _loc5_ = int(_loc3_.attributeV2);
            }
            itemBack.setExp(_loc5_,param2);
            updateTxtValue();
            if(panelName == "compoundPanel")
            {
               itemBack.setTime(param1.expiredTime,param1.id,param1.entityId,param2);
            }
         }
      }
      
      private function updateTxtValue() : void
      {
         if(txtValue)
         {
            if(itemBack.itemVo)
            {
               txtValue.text = "合成值" + itemBack.addValue;
            }
            else
            {
               txtValue.text = "";
            }
         }
      }
      
      protected function checkItemNum(param1:ItemVo) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            if(param1.entityId)
            {
               if(itemCurr.itemVo && param1.part != itemCurr.itemVo.part)
               {
                  alert(0,"部分不同");
                  return false;
               }
               if(_loc2_.prop && _loc2_.prop.itemVo.entityId == param1.entityId)
               {
                  setExp(_loc2_.prop.itemVo,-1);
                  _loc2_.removeProp();
               }
            }
            else if(_loc2_.prop && _loc2_.prop.itemVo.id == param1.id)
            {
               _loc3_++;
            }
            _loc4_++;
         }
         if(itemCurr.itemVo)
         {
            if(itemCurr.itemVo.entityId == param1.entityId)
            {
               itemCurr.clearData();
            }
         }
         if(param1.entityId)
         {
            return true;
         }
         if(_loc3_ < param1.count)
         {
            return true;
         }
         return false;
      }
      
      public function get expRemain() : int
      {
         return itemBack.expRemain;
      }
      
      public function get hasParam() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(!itemCurr.itemVo)
         {
            alert(0,"请先选择要合成的时装");
            return false;
         }
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(!_loc1_.prop)
            {
               _loc3_++;
            }
            _loc2_++;
         }
         if(_loc3_ == propMessage.propBodys.length)
         {
            alert(0,"合成栏没有时装或材料");
            return false;
         }
         if(itemCurr.itemVo.level == itemCurr.fashionVo.fashionMaxLev && itemCurr.fashionVo.nextFashionId == -1)
         {
            alert(0,"此时装已经满级，不可以再合成");
            return false;
         }
         return true;
      }
      
      public function get param() : Object
      {
         var _loc6_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc6_];
            if(_loc1_.prop)
            {
               _loc4_ = _loc1_.prop.itemVo;
               if(_loc4_.entityId)
               {
                  _loc2_.push(_loc4_.entityId);
               }
               else
               {
                  _loc5_.push(_loc4_.id);
               }
            }
            _loc6_++;
         }
         return {
            "entityId":itemCurr.itemVo.entityId,
            "consumeEntityId":_loc2_,
            "itemId":_loc5_
         };
      }
      
      public function get currentItemVo() : ItemVo
      {
         return itemCurr.itemVo;
      }
      
      public function get itemVo() : ItemVo
      {
         return _itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         _itemVo = param1;
         addPropToPropMessage(_itemVo);
      }
      
      public function getItemCurr() : FashionAItem
      {
         return itemCurr;
      }
      
      public function getItemBack() : FashionAItem
      {
         return itemBack;
      }
      
      public function get hasEmpty() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            if(_loc1_.prop == null)
            {
               _loc2_ = true;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
            if(itemCurr)
            {
               itemCurr.removeFromParent(true);
               itemCurr = null;
            }
            if(itemBack)
            {
               itemBack.removeFromParent(true);
               itemBack = null;
            }
            dragProp = null;
         }
         super.dispose();
      }
   }
}

