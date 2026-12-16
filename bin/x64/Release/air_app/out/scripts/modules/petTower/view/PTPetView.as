package modules.petTower.view
{
   import com.ywxgame.models.manager.PetTowerManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.pet.PetChallengDungeonVo;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   
   public class PTPetView extends BasicView
   {
      
      protected var petHeads:Array;
      
      protected var txts:Array = [];
      
      public function PTPetView(param1:MovieClip)
      {
         mainPanel = param1;
         super();
         petHeads = [mainPanel.p1,mainPanel.p2,mainPanel.p3];
         setPetText();
      }
      
      private function setPetText() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:TextField = null;
         _loc3_ = 0;
         while(_loc3_ < petHeads.length)
         {
            _loc1_ = petHeads[_loc3_];
            _loc2_ = this.createTextField(42,34,17,18,"center",12);
            _loc1_.addChild(_loc2_);
            txts.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function setMyPetHead() : void
      {
         var _loc5_:int = 0;
         var _loc1_:PetInfoVo = null;
         var _loc2_:MovieClip = null;
         this.removeIcon();
         var _loc3_:Array = ["前","中","后"];
         var _loc4_:Array = PetTowerManager.getIns().petTeams;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            txts[_loc5_].text = _loc3_[_loc5_];
            if(_loc1_)
            {
               _loc2_ = petHeads[_loc5_];
               CreateComponent.getPetHeadByResourceId(_loc2_.head,_loc1_.resourceId);
            }
            _loc5_++;
         }
      }
      
      public function setHisPetHead(param1:PetChallengDungeonVo) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         this.removeIcon();
         var _loc5_:Array = ["后","中","前"];
         var _loc4_:Array = param1.monsterIds.concat();
         _loc4_.reverse();
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            txts[_loc6_].text = _loc5_[_loc6_];
            if(_loc6_ < _loc4_.length)
            {
               _loc2_ = int(_loc4_[_loc6_]);
               _loc3_ = petHeads[_loc6_];
               CreateComponent.getMonsterHead(_loc3_.head,_loc2_);
            }
            _loc6_++;
         }
      }
      
      private function removeIcon() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < petHeads.length)
         {
            _loc1_ = petHeads[_loc2_];
            _loc1_.head.removeChildren();
            _loc2_++;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         mainPanel.visible = param1;
      }
   }
}

