package modules.petElf.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.petElf.model.PetElfProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class PetElfBagView extends BasicViewNumPage
   {
      
      protected var tabbar:McTabBar;
      
      protected var petView:BagPetView;
      
      protected var itemVos:Array;
      
      protected var currItemVoTabbarIndex:int = 0;
      
      public function PetElfBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("bagPanel");
         super.render();
         onePageNum = 16;
         propMessage = createPropBodyMessage(584,183,onePageNum,4,4,6);
         petView = new BagPetView(this.moduleName);
         petView.newAddEventListener("event-click",onClickPet);
         this.addChild(petView);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 2;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         Unify.hide(propMessage,petView);
         if(numPagebar)
         {
            numPagebar.visible = tabbar.tabbarIndex < 2;
         }
         if(tabbar.tabbarIndex === 0)
         {
            propMessage.visible = true;
            itemVos = Unify.bagToArray(BagModelManager.getIns().petElfs);
            createNumPageBar(itemVos.length,720,449);
         }
         else if(tabbar.tabbarIndex === 1)
         {
            propMessage.visible = true;
            _loc2_ = [];
            _loc3_ = 1720;
            while(_loc3_ <= 1729)
            {
               _loc2_.push(_loc3_);
               _loc3_++;
            }
            itemVos = BagModelManager.getIns().commonItems.getArrayByPropType(_loc2_);
            createNumPageBar(itemVos.length,720,449);
         }
         else if(tabbar.tabbarIndex === 2)
         {
            petView.visible = true;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = null;
         if(!itemVos)
         {
            return;
         }
         removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            if(_loc4_ < itemVos.length)
            {
               _loc3_ = itemVos[_loc4_];
               _loc2_ = propMessage.propBodys[_loc5_];
               _loc2_.addPropByItemVo(_loc3_);
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      protected function onClickPet(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.data as PropBody;
         if(PetElfProxy.canSend(_loc2_.prop))
         {
            this.clickPetElf(_loc2_);
         }
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         if(tabbar.tabbarIndex == 1)
         {
            return;
         }
         if(PetElfProxy.canSend(param1.prop))
         {
            this.clickPetElf(param1);
         }
      }
      
      protected function clickPetElf(param1:PropBody) : void
      {
         var _loc2_:ItemVo = param1.prop.itemVo;
         _loc2_.data2 = param1.data;
         this.newDispatchEvent("event-click",_loc2_);
         this.removeItemVo(_loc2_);
         this.currItemVoTabbarIndex = tabbar.tabbarIndex;
      }
      
      protected function removeItemVo(param1:ItemVo) : void
      {
         if(tabbar.tabbarIndex == 2)
         {
            if(petView.petItem)
            {
               petView.petItem.removeItemVo(param1);
            }
            return;
         }
         var _loc2_:int = itemVos.indexOf(param1);
         if(_loc2_ >= 0)
         {
            itemVos.splice(_loc2_,1);
            BagModelManager.getIns().petElfs.removeItemByEntityId(param1.entityId);
            this.updateViewer(recordPage);
         }
      }
      
      protected function addItemVo(param1:ItemVo) : void
      {
         if(tabbar.tabbarIndex != currItemVoTabbarIndex)
         {
            if(currItemVoTabbarIndex == 2)
            {
               petView.addItemVo(param1);
            }
            else
            {
               this.addBagItemVo(param1);
            }
         }
         else if(tabbar.tabbarIndex == 2)
         {
            if(petView.petItem)
            {
               petView.addItemVo(param1);
            }
         }
         else
         {
            this.addBagItemVo(param1);
         }
      }
      
      protected function addBagItemVo(param1:ItemVo) : void
      {
         var _loc2_:int = itemVos.indexOf(param1);
         if(_loc2_ === -1)
         {
            if(tabbar.tabbarIndex == 0)
            {
               itemVos.push(param1);
            }
            BagModelManager.getIns().petElfs.addItem(param1);
            Unify.itemVosSort(itemVos);
            this.updateViewer(recordPage);
         }
      }
      
      public function viewToBag(param1:Object) : void
      {
         this.addItemVo(param1 as ItemVo);
      }
      
      public function updateBag() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(tabbar.tabbarIndex === 0)
         {
            propMessage.visible = true;
            itemVos = Unify.bagToArray(BagModelManager.getIns().petElfs);
         }
         else if(tabbar.tabbarIndex === 1)
         {
            _loc1_ = [];
            _loc2_ = 1720;
            while(_loc2_ <= 1729)
            {
               _loc1_.push(_loc2_);
               _loc2_++;
            }
            itemVos = BagModelManager.getIns().commonItems.getArrayByPropType(_loc1_);
         }
         this.updateViewer(recordPage);
      }
      
      public function updateIndex(param1:Object) : void
      {
         var _loc2_:McButton = null;
         if(tabbar)
         {
            _loc2_ = tabbar.getMcButtonByIndex(2);
            _loc2_.buttonmc.visible = param1 <= 1;
            if(param1 > 1)
            {
               tabbar.tabbarIndex = 0;
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPage;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;

class BagPetView extends BasicViewNumPage
{
   
   private var items:Array = [];
   
   private var datas:Array = [];
   
   private var currItemVoIndex:int = 0;
   
   public var petItem:BagPetItem;
   
   public function BagPetView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc4_:int = 0;
      var _loc3_:BagPetItem = null;
      var _loc1_:PetInfoVo = null;
      onePageNum = 3;
      _loc4_ = 0;
      while(_loc4_ < onePageNum)
      {
         _loc3_ = new BagPetItem(this.moduleName);
         this.addChild(_loc3_);
         _loc3_.newAddEventListener("event-click",onClick);
         items.push(_loc3_);
         _loc4_++;
      }
      Unify.displayRank(items,1,0,-1,603,168);
      var _loc2_:Array = PetHorseManager.getIns().bagPets;
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length)
      {
         _loc1_ = _loc2_[_loc4_];
         if(_loc1_.equipment.petElf)
         {
            datas.push(_loc1_);
         }
         _loc4_++;
      }
      createNumPageBar(datas.length,720,473);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:Object = null;
      var _loc2_:BagPetItem = null;
      Unify.hide(items);
      _loc5_ = 0;
      while(_loc5_ < onePageNum)
      {
         _loc4_ = int(getArrayIndex(_loc5_));
         if(_loc4_ < datas.length)
         {
            _loc3_ = datas[_loc4_];
            _loc2_ = items[_loc5_];
            _loc2_.visible = true;
            _loc2_.setData(_loc3_);
         }
         _loc5_++;
      }
   }
   
   protected function onClick(param1:MoonEvent) : void
   {
      petItem = param1.currentTarget as BagPetItem;
      this.newDispatchEvent("event-click",param1.data);
      currItemVoIndex = recordPage;
   }
   
   public function addItemVo(param1:ItemVo) : void
   {
      var _loc3_:int = 0;
      var _loc2_:PetInfoVo = null;
      _loc3_ = 0;
      while(_loc3_ < datas.length)
      {
         _loc2_ = datas[_loc3_];
         if(_loc2_.equipment.petElf == null)
         {
            _loc2_.equipment.petElf = param1;
            _loc2_.petUserVo.equipments.addItem(param1);
            if(_loc2_.horseUserVo)
            {
               _loc2_.horseUserVo.equipments.addItem(param1);
            }
         }
         _loc3_++;
      }
      updateViewer(recordPage);
   }
}

class BagPetItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var petInfoVo:PetInfoVo;
   
   private var propBody:PropBody;
   
   public var entityId:String;
   
   public function BagPetItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("bagPetItem");
      this.propMessage = this.createPropBodyMessage(76,38,1);
      propBody = this.propMessage.propBodys[0];
      this.txtName = this.createTextField(33,7,146,25,"center",18);
   }
   
   public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      txtName.text = petInfoVo.petItemVo.petName;
      this.removePropBodyAll(propMessage);
      if(petInfoVo.equipment.petElf)
      {
         entityId = petInfoVo.equipment.petElf.entityId;
         propBody.addPropByItemVo(petInfoVo.equipment.petElf);
         this.addPropBodyEvent(propMessage);
      }
   }
   
   public function removeItemVo(param1:ItemVo) : void
   {
      this.removePropBodyAll(propMessage);
      petInfoVo.petUserVo.equipments.removeItem(param1);
      if(petInfoVo.horseUserVo)
      {
         petInfoVo.horseUserVo.equipments.removeItem(param1);
      }
      petInfoVo.equipment.petElf = null;
   }
   
   override protected function onClickPropHandler(param1:PropBody) : void
   {
      param1.data = petInfoVo.petItemVo.entityId;
      this.newDispatchEvent("event-click",param1);
   }
}
