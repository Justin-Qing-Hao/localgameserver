package modules.maxYearTogether.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PetBagView extends BasicViewScroll
   {
      
      private var items:Array = [];
      
      private var type:String;
      
      private var txtTip:TextField;
      
      public function PetBagView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc3_:PetInfoVo = null;
         var _loc2_:PetItem = null;
         mainPanel = addMovieClipAt("petBagPanel");
         super.render();
         createScroll(820,85,714,415);
         this.addBtnEventByName("btn_close");
         var _loc1_:Array = PetHorseManager.getIns().bagPets;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc5_];
            if(_loc3_.horseUserVo && _loc3_.petItemVo.switchAble && _loc3_.horseUserVo.isHeti())
            {
               _loc3_ = PetHorseManager.getIns().getPetInfoVoClone(_loc3_.petItemVo.entityId);
               _loc3_.petItemVo.id = _loc3_.horseUserVo.configVo.id;
               _loc4_.push(_loc3_);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = new PetItem(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            this.addItem(_loc2_);
            items.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(items,4,1,0,2,1);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            items[_loc5_].setData(_loc4_[_loc5_]);
            _loc5_++;
         }
         txtTip = this.createTextField(196,508,516,23,"center",16,10705462);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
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

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicView;
import modules.utils.PetDisplay;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;

class PetItem extends BasicView
{
   
   private var vo:PetInfoVo;
   
   private var txtLevel:TextField;
   
   private var txtName:TextField;
   
   private var txtFight:TextField;
   
   private var container:MovieClip;
   
   private var petDisplay:PetDisplay;
   
   public function PetItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("petItem");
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
   
   private function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple("点击可选择",mainPanel);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      TipsManager.getIns().removeTips();
      this.newDispatchEvent("event-click",vo);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as PetInfoVo;
      update();
   }
   
   public function update() : void
   {
      txtName.text = vo.petItemVo.name;
      txtFight.text = "战力:" + vo.petItemVo.fightPower;
      petDisplay.create(vo);
      petDisplay.scaleX = petDisplay.scaleY = 0.7;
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
