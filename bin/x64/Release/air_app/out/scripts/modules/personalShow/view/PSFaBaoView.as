package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSFaBaoView extends PSBasicView
   {
      
      public function PSFaBaoView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "法宝";
         this.key = "FaBao";
         this.onePageNum = 8;
         this.createItem();
         Unify.displayRank(items,4,2,2,76,98);
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.PowerAttributeVo;
import models.vo.players.ItemVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import org.moon.event.MoonEvent;

class Item extends PSBasicItem
{
   
   private var txtFight:TextField;
   
   public function Item()
   {
      super();
      this.itemBg.width = 196;
      this.itemBg.height = 216;
      this.txtName.x = 46;
      this.txtName.y = 155;
      this.txtName.width = 102;
      this.txtFight = this.createTextField(42,181,115,23);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      iconLoad.loadByResource(Unify.vo(itemVo.id).resourceId,"icon1");
      this.txtName.text = itemVo.level + "级" + itemVo.name;
      this.txtFight.text = "战力：" + this.getFightPower(itemVo);
   }
   
   override protected function onComplete(param1:MoonEvent) : void
   {
      iconLoad.scaleX = iconLoad.scaleY = 0.8;
      iconLoad.x = this.itemBg.width - iconLoad.width >> 1;
      iconLoad.y = 7;
   }
   
   protected function getFightPower(param1:ItemVo) : int
   {
      var _loc3_:PowerAttributeVo = ItemVoManager.getIns().getConfigVoById(1,"PowerAttribute") as PowerAttributeVo;
      var _loc2_:Number = param1.hpMax * _loc3_.hpMax + param1.mpMax * _loc3_.mpMax + param1.atk * _loc3_.atk + param1.phyDef * _loc3_.phyDef + param1.hit * _loc3_.hit + param1.dodge * _loc3_.dodge;
      _loc2_ += param1.critical * _loc3_.critical + param1.toughness * _loc3_.toughness + param1.lucky * _loc3_.lucky + param1.guardian * _loc3_.guardian + param1.reHP * _loc3_.reHP + param1.reMP * _loc3_.reMP;
      return Math.round(_loc2_);
   }
}
