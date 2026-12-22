package modules.refineEquip.view
{
   import flash.text.TextField;
   import models.vo.module.ConsumeConfigVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;

   public class REInheritView extends REAbcView
   {

      private var txtName:TextField;

      private var txtConsume:TextField;

      private var item1:Item;

      private var item2:Item;

      private var propBody:PropBody;

      public function REInheritView()
      {
         super();
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("inheritPanel");
         super.render();
         this.createText();
         this.createProp();
         this.createItem();
         this.setButton(false);
      }

      private function createItem() : void
      {
         item1 = new Item(this.getMc("item1"));
         item2 = new Item(this.getMc("item2"));
         item1.newAddEventListener("event-click",onRemoveItem);
      }

      private function createProp() : void
      {
         onePageNum = 1;
         propMessage = createPropBodyMessage(316,360,onePageNum,1);
         propBody = propMessage.propBodys[0];
      }

      private function createText() : void
      {
         this.txtName = this.createTextField(289,433,112,23);
         this.txtConsume = this.createTextField(273,458,152,23);
         var _loc1_:ConsumeConfigVo = Unify.vo(19,"ConsumeConfig");
         this.txtConsume.text = "消耗：" + _loc1_.consume_count + "灵魂";
      }

      private function onRemoveItem(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",itemVo);
      }

      private function removeProp() : void
      {
         item1.clearData();
         item2.clearData();
         this.setButton(false);
         this.removePropBodyAll(propMessage);
      }

      private function removeStone() : void
      {
         item2.setData();
         this.setButton(false);
         this.removePropBodyAll(propMessage);
      }

      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            this.removeStone();
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            showTipsManager(_loc2_);
         }
      }

      private function setButton(param1:Boolean) : void
      {
         this.txtConsume.visible = param1;
         this.txtName.visible = param1;
         this.buttonIsGray(this.getBtn("btnSumbit"),!param1);
      }

      override protected function showProp() : void
      {
         if(itemVo == null)
         {
            this.removeProp();
            return;
         }
         this.setButton(false);
         item1.setItemVo(itemVo);
         var _loc1_:ItemVo = itemVo.clone;
         _loc1_.extract = itemVo.extract;
         item2.setItemVo(_loc1_);
      }

      public function setStone(param1:Object) : void
      {
         var _loc2_:ItemVo = param1.clone;
         if(_loc2_.part == itemVo.part)
         {
            this.removePropBodyAll(propMessage);
            propMessage.propBodys[0].addPropByItemVo(_loc2_);
            this.txtName.text = propMessage.propBodys[0].prop.Name;
            this.addPropBodyEvent(propMessage);
            this.setButton(true);
            item2.setOldData(_loc2_);
         }
         else
         {
            this.alert(0,"请放入相同的部位装备");
         }
      }

      public function clear() : void
      {
         this.removeProp();
      }

      override public function get param() : Object
      {
         var _loc1_:String = propMessage.propBodys[0].prop.itemVo.entityId;
         return {
            "entityId":_loc1_,
            "targetId":itemVo.entityId
         };
      }

      public function get overstep() : int
      {
         return item2.overstep;
      }

      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.RefineEquipManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.EquipmentVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicView
{

   private var txtName:TextField;

   private var txtAttr:TextField;

   private var itemVo:ItemVo;

   private var equipmentVo:EquipmentVo;

   private var startExp:int;

   private var startLevel:int;

   private var frame:int;

   public var overstep:int;

   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtName = this.createTextField(20,105,114,21,"center",14);
      txtAttr = this.createtTitleTextMultiline(0,130,130,130,"");
      propMessage = createPropBodyMessage(43,31,1,1);
      frame = param1.name == "item1" ? 1 : 2;
      this.getMc("title").gotoAndStop(frame);
      this.addItem(txtName);
      this.addItem(txtAttr);
      this.addItem(propMessage);
   }

   public function setItemVo(param1:ItemVo) : void
   {
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(param1);
      if(frame == 1)
      {
         this.addPropBodyEvent(propMessage);
      }
      this.equipmentVo = Unify.vo(param1.id,"Equipment");
      this.txtName.text = equipmentVo.name;
      this.itemVo = param1;
      this.setData();
   }

   public function setData() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Object = null;
      var _loc3_:Array = AttributeValue.getNameValues(itemVo);
      txtAttr.text = "";
      _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc1_ = _loc3_[_loc2_];
         txtAttr.appendText(_loc1_.name + _loc1_.sign + _loc1_.num + "\n");
         _loc2_++;
      }
   }

   public function setOldData(param1:ItemVo) : void
   {
      var _loc2_:String = RefineEquipManager.getIns().getNewAttr(itemVo.clone,param1);
      txtAttr.text = _loc2_;
   }

   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      super.onMousePropHandler(param1);
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "click")
      {
         this.newDispatchEvent("event-click",itemVo);
         TipsManager.getIns().removeTips();
      }
   }

   public function clearData() : void
   {
      txtName.text = "";
      txtAttr.text = "";
      this.removePropBodyAll(propMessage);
   }
}
