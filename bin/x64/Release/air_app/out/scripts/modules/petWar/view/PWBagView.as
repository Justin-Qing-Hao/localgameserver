package modules.petWar.view
{
   import flash.text.TextField;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PWBagView extends BasicViewScroll
   {
      
      private var items:Array = [];
      
      private var type:String;
      
      private var txtTip:TextField;
      
      public function PWBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:PetItem = null;
         mainPanel = addMovieClipAt("petBagPanel");
         super.render();
         createScroll(820,85,714,415);
         var _loc1_:Array = Unify.vos("PetBattleLocker");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new PetItem(this.moduleName);
            _loc2_.setPos(_loc3_ + 1);
            _loc2_.newAddEventListener("event-click",onClick);
            this.addItem(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,4,1,0,2,1);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            items[_loc3_].setData(_loc1_[_loc3_]);
            _loc3_++;
         }
         txtTip = this.createTextField(196,508,516,23,"center",16,10705462);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function setType(param1:String) : void
      {
         this.type = param1;
         var _loc2_:Array = Unify.tip(1192).split(";");
         if(this.type == "TYPE_SELECT")
         {
            txtTip.text = _loc2_[0];
         }
         else
         {
            txtTip.text = _loc2_[1];
         }
      }
      
      public function getType() : String
      {
         return this.type;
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
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetBattleLockerAttVo;
import models.vo.pet.PetBattleLockerVo;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicView;
import modules.petWar.model.PetWarProxy;
import modules.utils.PetDisplay;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;

class PetItem extends BasicView
{
   
   private var btnArrow:SimpleButton;
   
   private var vo:PetBattleLockerVo;
   
   private var txtLevel:TextField;
   
   private var txtName:TextField;
   
   private var txtFight:TextField;
   
   private var container:MovieClip;
   
   private var pos:int = 1;
   
   private var petDisplay:PetDisplay;
   
   public function PetItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("petItem");
      btnArrow = this.getBtn("btnArrow");
      btnArrow.visible = false;
      txtLevel = this.createTextField(40,141,48,23,"left");
      txtName = this.createTextField(31,160,100,23);
      txtFight = this.createTextField(37,180,97,21,"center",14,16774297,true,8857088);
      container = this.getMc("container");
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
      var _loc2_:Sprite = BasicUI.getRect(170,200,0,0,0,0);
      mainPanel.addChild(_loc2_);
      _loc2_.addEventListener("mouseOver",onOver);
      _loc2_.addEventListener("click",onClick);
   }
   
   public function setPos(param1:int) : void
   {
      pos = param1;
   }
   
   private function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple("点击可选择",mainPanel);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      TipsManager.getIns().removeTips();
      this.newDispatchEvent("event-click",pos);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as PetBattleLockerVo;
      update();
   }
   
   public function update() : void
   {
      var _loc10_:PetInfoVo = null;
      var _loc9_:String = null;
      var _loc6_:PetBattleLockerAttVo = null;
      var _loc1_:Object = null;
      var _loc3_:Object = PetWarProxy.serverData;
      var _loc7_:Array = _loc3_.pet.btlPet;
      var _loc8_:Object = _loc3_.pet.sysPet[pos];
      var _loc5_:int = 1;
      var _loc2_:int = int(vo.petId);
      var _loc4_:int = int(vo.sex);
      if(_loc8_)
      {
         _loc5_ = int(_loc8_.lv);
      }
      this.getMc("iconYsz").visible = _loc7_.indexOf(String(pos)) >= 0;
      this.getMc("iconSys").visible = false;
      if(_loc8_ && _loc8_.my)
      {
         _loc10_ = PetHorseManager.getIns().getPetInfoVoByEntityId(_loc8_.my);
         if(_loc10_)
         {
            txtName.text = _loc10_.configVo.name;
            txtFight.text = "战力:" + _loc10_.petItemVo.fightPower;
            _loc4_ = _loc10_.petItemVo.sex;
            _loc2_ = _loc10_.configVo.id;
            petDisplay.create(_loc10_,true);
         }
      }
      else
      {
         _loc9_ = "1" + _loc5_;
         _loc6_ = Unify.vo(_loc9_,"PetBattleLockerAtt");
         if(!_loc6_)
         {
            _loc9_ = "2" + _loc5_;
            _loc6_ = Unify.vo(_loc9_,"PetBattleLockerAtt");
         }
         txtName.text = vo.name;
         txtFight.text = "战力:" + _loc6_.fightPower;
         _loc1_ = _loc6_.cloneToObject();
         _loc1_.id = vo.petId;
         _loc1_.facadeId = vo.facadeId;
         _loc1_.sex = vo.sex;
         petDisplay.create(PetHorseManager.getIns().getPetInfoVoByData(_loc1_),true);
         this.getMc("iconSys").visible = true;
      }
   }
   
   override public function dispose() : void
   {
      if(petDisplay)
      {
         petDisplay.dispose();
         petDisplay = null;
      }
      super.dispose();
   }
}
