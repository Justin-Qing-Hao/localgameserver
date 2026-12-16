package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSFairyView extends PSBasicView
   {
      
      public function PSFairyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "幻兽";
         this.key = "Fairy";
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

import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import org.moon.event.MoonEvent;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 196;
      this.itemBg.height = 216;
      this.txtName.x = 47;
      this.txtName.y = 164;
      this.txtName.width = 103;
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      iconLoad.loadByResource(Unify.vo(itemVo.id + "_" + itemVo.step).resourceId,"icon1");
      this.txtName.text = itemVo.level + "级" + itemVo.name;
   }
   
   override protected function onComplete(param1:MoonEvent) : void
   {
      iconLoad.scaleX = iconLoad.scaleY = 0.8;
      iconLoad.x = this.itemBg.width - iconLoad.width >> 1;
      iconLoad.y = 7;
   }
}
