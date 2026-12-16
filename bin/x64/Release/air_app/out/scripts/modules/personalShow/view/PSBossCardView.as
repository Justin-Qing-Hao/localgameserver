package modules.personalShow.view
{
   import modules.utils.Unify;
   
   public class PSBossCardView extends PSBasicView
   {
      
      public function PSBossCardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.name = "妖王帖";
         this.key = "BossCard";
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

import com.wdcgame.engine.managers.ManModelManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.UserVO;
import models.vo.pet.PetInfoVo;
import modules.personalShow.view.PSBasicItem;
import modules.utils.Unify;
import viewers.component.ManDisplay;

class Item extends PSBasicItem
{
   
   private var roleDisplay:ManDisplay;
   
   private var petInfoVo:PetInfoVo;
   
   private var txtFight:TextField;
   
   private var star:MovieClip;
   
   private var id:Number;
   
   public function Item()
   {
      super();
      this.itemBg.width = 196;
      this.itemBg.height = 216;
      this.txtName.x = 46;
      this.txtName.y = 180;
      this.txtName.width = 102;
      this.star = this.addMovieClip("star",13,160);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      this.id = itemVo.monsterCardId;
      this.txtName.text = Unify.vo(id).name;
      var _loc2_:int = int(itemVo.level);
      this.star.gotoAndStop(_loc2_);
      this.star.x = this.itemBg.width - this.star.width >> 1;
      this.createRole();
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         this.removeChild(roleDisplay.gameObject);
         roleDisplay.Destroy();
         roleDisplay = null;
      }
   }
   
   private function createRole() : void
   {
      removeRole();
      roleDisplay = new ManDisplay(id,UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(id)),100,150);
      roleDisplay.gameObject.scaleX = roleDisplay.gameObject.scaleY = 0.8;
      this.addChild(roleDisplay.gameObject);
   }
   
   override public function dispose() : void
   {
      this.removeRole();
      super.dispose();
   }
}
