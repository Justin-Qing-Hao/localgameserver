package modules.petWar.view
{
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class PWFightGroupView extends BasicView
   {
      
      private var items:Array = [];
      
      private var currItem:PetItem;
      
      public function PWFightGroupView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         mainPanel = addMovieClipAt("petFightGroupPanel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new PetItem(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         update();
         this.createtTitleTextMultiline(164,124,597,50,"",1193,16);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         currItem = param1.currentTarget as PetItem;
         if(currItem.isUp)
         {
            this.newDispatchEvent("add");
         }
         else
         {
            this.newDispatchEvent("event-click",param1.data);
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.dispose();
            _loc2_++;
         }
         items.length = 0;
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetBattleLockerAttVo;
import models.vo.pet.PetBattleLockerVo;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicView;
import modules.petWar.model.PetWarProxy;
import modules.utils.PetDisplay;
import modules.utils.Unify;

class PetItem extends BasicView
{
   
   private var container:MovieClip;
   
   private var txtName:TextField;
   
   private var txtFight:TextField;
   
   private var petDisplay:PetDisplay;
   
   public var index:int;
   
   public function PetItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.index = param1.name.split("item")[1];
      txtName = this.createTextField(19,195,100,23,"center");
      txtFight = this.createTextField(21,216,97,21,"center",14,16774297,true,8857088);
      this.addItem(txtName);
      this.addItem(txtFight);
      this.addBtnEventByName("btn_close");
      this.addBtnEventByName("btn_up");
      container = this.getMc("container");
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",index);
   }
   
   public function get isUp() : Boolean
   {
      return this.getBtn("btn_up").visible;
   }
   
   public function update() : void
   {
      var _loc6_:int = 0;
      var _loc7_:PetBattleLockerVo = null;
      var _loc13_:Object = null;
      var _loc10_:int = 0;
      var _loc1_:int = 0;
      var _loc2_:int = 0;
      var _loc5_:PetInfoVo = null;
      var _loc4_:String = null;
      var _loc11_:PetBattleLockerAttVo = null;
      var _loc9_:Object = null;
      var _loc3_:Object = PetWarProxy.serverData.pet.btlPet;
      var _loc8_:Object = PetWarProxy.serverData.pet.sysPet;
      var _loc12_:Boolean = Boolean(_loc3_[index]);
      container.visible = txtName.visible = txtFight.visible = this.getBtn("btn_close").visible = _loc12_;
      this.getBtn("btn_up").visible = index == _loc3_.length;
      if(_loc12_)
      {
         _loc6_ = int(_loc3_[index]);
         _loc7_ = Unify.vo(_loc6_,"PetBattleLocker");
         _loc13_ = _loc8_[_loc6_];
         _loc10_ = 1;
         _loc1_ = _loc7_.petId;
         _loc2_ = _loc7_.sex;
         if(_loc13_)
         {
            _loc10_ = int(_loc13_.lv);
         }
         if(_loc13_ && _loc13_.my)
         {
            _loc5_ = PetHorseManager.getIns().getPetInfoVoByEntityId(_loc13_.my);
            txtName.text = _loc5_.configVo.name;
            txtFight.text = "战力:" + _loc5_.petItemVo.fightPower;
            _loc2_ = _loc5_.petItemVo.sex;
            _loc1_ = _loc5_.configVo.id;
            petDisplay.create(_loc5_,true);
         }
         else
         {
            _loc4_ = "1" + _loc10_;
            _loc11_ = Unify.vo(_loc4_,"PetBattleLockerAtt");
            txtName.text = _loc7_.name;
            txtFight.text = "战力:" + _loc11_.fightPower;
            _loc9_ = _loc11_.cloneToObject();
            _loc9_.id = _loc7_.petId;
            _loc9_.facadeId = _loc7_.facadeId;
            _loc9_.sex = _loc7_.sex;
            petDisplay.create(PetHorseManager.getIns().getPetInfoVoByData(_loc9_),true);
         }
      }
   }
   
   override public function dispose() : void
   {
      if(petDisplay)
      {
         petDisplay.dispose();
         petDisplay = null;
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btn_up");
      }
      super.dispose();
   }
}
