package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSWingView extends PSBasicView
   {
      
      public function PSWingView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "翅膀";
         this.key = "Wing";
         this.onePageNum = 20;
         this.createItem();
         Unify.displayRank(items,5,8,6,80,105);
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
import modules.utils.prop.Prop;

class Item extends PSBasicItem
{
   
   public function Item()
   {
      super();
      this.itemBg.width = 150;
      this.itemBg.height = 100;
      this.txtName.x = 32;
      this.txtName.y = 66;
      this.txtName.width = 87;
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      prop = new Prop(itemVo.id);
      prop.isCenter = false;
      prop.x = 49;
      prop.y = 8;
      this.addChild(prop);
      if(itemVo.name != "")
      {
         this.txtName.text = itemVo.name;
      }
      else
      {
         this.txtName.text = "外观  " + Unify.vo(itemVo.id,"WingFacade").name + "";
      }
   }
}
