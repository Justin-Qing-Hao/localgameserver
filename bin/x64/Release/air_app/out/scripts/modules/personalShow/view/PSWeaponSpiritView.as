package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSWeaponSpiritView extends PSBasicView
   {
      
      public function PSWeaponSpiritView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "器灵";
         this.key = "WeaponSpirit";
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

import com.ywxgame.models.manager.FightPowerManager;
import flash.text.TextField;
import models.vo.module.WeaponSpiritVo;
import models.vo.players.ItemVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends PSBasicItem
{
   
   private var txtFight:TextField;
   
   private var maxIcon:IconLoad;
   
   public function Item()
   {
      super();
      this.itemBg.width = 196;
      this.itemBg.height = 216;
      this.txtName.x = 46;
      this.txtName.y = 165;
      this.txtName.width = 102;
      this.txtFight = this.createTextField(46,185,102,23);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc2_:ItemVo = param1 as ItemVo;
      var _loc3_:WeaponSpiritVo = Unify.vo(_loc2_.id,"WeaponSpirit");
      this.txtName.text = _loc3_.name;
      this.txtFight.text = "战力：" + FightPowerManager.getIns().getFightPowerByItemVo(_loc2_);
      if(maxIcon)
      {
         maxIcon.removeFromParent(true);
         maxIcon = null;
      }
      maxIcon = new IconLoad();
      maxIcon.x = 100;
      maxIcon.y = 145;
      this.addChild(maxIcon);
      maxIcon.addCartoon(_loc3_.showSwf,"idle");
   }
}
