package modules.personalShow.view
{
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSWardRobeView extends PSBasicView
   {
      
      public function PSWardRobeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "衣柜";
         this.key = "WardRobe";
         this.onePageNum = 20;
         this.createItem();
         Unify.displayRank(items,5,8,6,80,105);
      }
      
      override public function setData(param1:Object) : void
      {
         this.datas = PSDataManager.getIns().getBag(int(param1)) as Array;
         this.datas.sort();
         this.total = this.datas.length;
         this.createNumPage();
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

import com.ywxgame.models.manager.WardRobeManager;
import models.vo.module.WardRobeVo;
import models.vo.players.ItemVo;
import modules.personalShow.model.PSDataManager;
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
      var _loc3_:Object = null;
      super.setData(param1);
      var _loc2_:int = Number(param1);
      var _loc4_:WardRobeVo = Unify.vo(_loc2_,"WardRobe");
      itemVo = new ItemVo(_loc2_);
      prop = new Prop(itemVo.id);
      prop.x = 49;
      prop.y = 8;
      this.addChild(prop);
      this.txtName.text = _loc4_.name;
      if(_loc4_.wardRobePart === "wardRobeTitle")
      {
         if(WardRobeManager.getIns().getCheckVipTitle(_loc2_))
         {
            _loc3_ = PSDataManager.getIns().getVipTitle();
            if(_loc3_)
            {
               this.removeChild(prop);
               prop = new Prop(_loc3_.id);
               prop.x = 49;
               prop.y = 8;
               this.addChild(prop);
            }
         }
         prop.isCenter = true;
         prop.updatePos(-10,-5);
      }
      else
      {
         prop.isCenter = false;
         prop.updatePos();
      }
   }
}
