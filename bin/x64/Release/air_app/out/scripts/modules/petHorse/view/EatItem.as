package modules.petHorse.view
{
   import flash.geom.Point;
   import models.vo.pet.PetAttributeResetVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class EatItem extends BasicView
   {
      
      private var items:Array = [];
      
      public function EatItem()
      {
         super();
      }
      
      public function setData(param1:int) : void
      {
         var _loc3_:Item = null;
         var _loc2_:Array = Unify.vos("PetAttributeReset");
         var _loc4_:Array = [];
         for each(var _loc5_:PetAttributeResetVo in _loc2_)
         {
            if(_loc5_.resetType == param1)
            {
               _loc4_.push(_loc5_);
            }
         }
         Unify.arraySortByParam(_loc4_,"order");
         for each(_loc5_ in _loc4_)
         {
            _loc3_ = new Item();
            _loc3_.setData(_loc5_);
            _loc3_.newAddEventListener("event-click",onClick);
            this.addChild(_loc3_);
            items.push(_loc3_);
            if(param1 == 1)
            {
               _loc3_.hideBtnMore();
            }
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function displayRank(param1:Number, param2:Number, param3:Number) : void
      {
         Unify.displayRank(items,items.length,param3,0,param1,param2);
      }
      
      public function update() : void
      {
         for each(var _loc1_:Item in items)
         {
            _loc1_.update();
         }
      }
      
      public function getBtnPos(param1:int) : Point
      {
         var _loc3_:Point = null;
         for each(var _loc2_:Item in items)
         {
            _loc3_ = _loc2_.getBtnPos(param1);
            if(_loc3_)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.geom.Point;
import models.vo.pet.PetAttributeResetVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;

class Item extends BasicView
{
   
   private var vo:PetAttributeResetVo;
   
   private var propBody:PropBody;
   
   private var cvo:ConsumeVo;
   
   private var btnMore:SimpleButton;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "petHorse";
      this.mainPanel = this.addMovieClip("eatItem");
      btnMore = this.getBtn("btnMore");
      getBtn("btn").addEventListener("click",onClick);
      propMessage = createPropBodyMessage();
      propBody = propMessage.propBodys[0];
   }
   
   public function setData(param1:PetAttributeResetVo) : void
   {
      this.vo = param1;
      this.update();
   }
   
   public function update() : void
   {
      this.removePropBodyAll(propMessage);
      cvo = ConsumeManager.getIns().getShowValues(vo)[0];
      propBody.addPropByItemVo(new ItemVo(vo.id,0));
      propBody.addFenShu(cvo.numFormat,cvo.colorItem);
      this.addPropBodyEvent(propMessage);
      btnMore.addEventListener("click",onClickMore);
   }
   
   public function hideBtnMore() : void
   {
      this.hide("btnMore");
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(cvo.hasItem)
      {
         this.newDispatchEvent("event-click",propBody);
      }
      else
      {
         fastBuyItem({
            "itemId":vo.id,
            "backFun":backBuy
         });
      }
   }
   
   protected function onClickMore(param1:MouseEvent) : void
   {
      if(cvo.hasItem)
      {
         this.newDispatchEvent("event-click",propBody,"more");
      }
      else
      {
         fastBuyItem({
            "itemId":vo.id,
            "backFun":backBuy
         });
      }
   }
   
   public function getBtnPos(param1:int) : Point
   {
      var _loc2_:* = null;
      if(param1 === propBody.prop.ID)
      {
         return this.localToGlobal(new Point(btnMore.x,btnMore.y));
      }
      return null;
   }
   
   private function backBuy() : void
   {
      alert(0,"购买成功");
      update();
   }
   
   override public function dispose() : void
   {
      getBtn("btn").removeEventListener("click",onClick);
      btnMore.removeEventListener("click",onClickMore);
      super.dispose();
   }
}
