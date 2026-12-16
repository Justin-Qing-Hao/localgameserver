package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSTitleView extends PSBasicView
   {
      
      public function PSTitleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "称号";
         this.key = "Title";
         this.onePageNum = 20;
         this.createItem();
         Unify.displayRank(items,4,10,14,76,107);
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

import models.vo.module.TitleVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import modules.utils.prop.Prop;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 190;
      this.itemBg.height = 71;
      this.txtName.x = 63;
      this.txtName.y = 41;
      this.txtName.width = 67;
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      prop = new Prop(itemVo.id);
      prop.isCenter = false;
      prop.x = 36;
      prop.y = 8;
      this.addChild(prop);
      var _loc2_:TitleVo = Unify.vo(itemVo.id) as TitleVo;
      this.txtName.text = "等级：" + Unify.getLevelFormat(_loc2_.lv);
   }
}
