package modules.personalShow.view
{
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSPetView extends PSBasicView
   {
      
      public function PSPetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "灵宠";
         this.key = "Pet";
         this.onePageNum = 8;
         this.createItem();
         Unify.displayRank(items,4,2,2,76,98);
      }
      
      override protected function getItem() : PSBasicItem
      {
         return new Item();
      }
      
      override public function setData(param1:Object) : void
      {
         this.datas = PSDataManager.getIns().getBag(int(param1)) as Array;
         this.total = this.datas.length;
         this.createNumPage();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.PetDisplay;

class Item extends PSBasicItem
{
   
   private var petDisplay:PetDisplay;
   
   private var petInfoVo:PetInfoVo;
   
   private var txtFight:TextField;
   
   private var star:MovieClip;
   
   public function Item()
   {
      super();
      this.itemBg.width = 196;
      this.itemBg.height = 216;
      this.txtName.x = 46;
      this.txtName.y = 160;
      this.txtName.width = 102;
      this.txtFight = this.createTextField(46,180,102,23);
      this.star = this.addMovieClip("star",13,140);
      petDisplay = new PetDisplay();
      petDisplay.scaleX = petDisplay.scaleY = 0.8;
      petDisplay.x = 100;
      petDisplay.y = 130;
      this.addChild(petDisplay);
   }
   
   override public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      this.createRole();
      this.txtName.text = petInfoVo.petItemVo.level + "级" + petInfoVo.petItemVo.petName;
      this.txtFight.text = "战力：" + petInfoVo.petItemVo.fightPower;
      this.star.gotoAndStop(petInfoVo.petItemVo.quality);
      this.star.x = this.itemBg.width - this.star.width >> 1;
   }
   
   private function removeRole() : void
   {
      petDisplay.removePet();
   }
   
   private function createRole() : void
   {
      removeRole();
      petDisplay.create(petInfoVo);
   }
}
