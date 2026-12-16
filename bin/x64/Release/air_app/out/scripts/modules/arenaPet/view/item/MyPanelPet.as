package modules.arenaPet.view.item
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import models.managers.UserModelManager;
   import models.vo.module.ChallengeRankRewardVo;
   import models.vo.pet.PetInfoVo;
   import modules.arena.view.item.MyPanel;
   import modules.utils.CreateComponent;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   
   public class MyPanelPet extends MyPanel
   {
      
      protected var petHeads:Array;
      
      public function MyPanelPet(param1:MovieClip)
      {
         super(param1);
         petHeads = [mainPanel.p1,mainPanel.p2,mainPanel.p3];
         Unify.gotoAndStop(petHeads);
         rewardTipId = 535;
      }
      
      override protected function getValues() : Array
      {
         var _loc5_:int = 0;
         var _loc2_:PetInfoVo = null;
         var _loc4_:int = 0;
         var _loc3_:Array = PetHorseManager.getIns().petTeams;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_];
            _loc4_ += _loc2_.petItemVo.fightPower;
            _loc5_++;
         }
         return [data.self.rank == -1 ? "未上榜" : data.self.rank + 1,data.self.totalScore || 0,_loc4_,data.self.battleScore || 0,Unify.petArenaMoney,EveryWeekSetting.getIns().petArenaWinNumCurr,UserModelManager.getIns().getCurretPlayerInfo().petArenaWinNumTotal];
      }
      
      override protected function setRoleHead() : void
      {
         Unify.gotoAndStop(petHeads);
         this.setPetHead();
      }
      
      public function setPetHead() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:PetInfoVo = null;
         Unify.hide(petHeads);
         _loc4_ = 0;
         while(_loc4_ < petHeads.length)
         {
            _loc2_ = petHeads[_loc4_];
            _loc2_.head.removeChildren();
            _loc4_++;
         }
         var _loc3_:Array = PetHorseManager.getIns().petTeams;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = petHeads[_loc4_];
            _loc2_.visible = true;
            getPetHead(_loc2_.head,_loc1_.resourceId);
            _loc4_++;
         }
         this.updateText();
      }
      
      override protected function getSubType(param1:ChallengeRankRewardVo) : String
      {
         return param1.pet_subType;
      }
      
      override protected function getCount(param1:ChallengeRankRewardVo) : String
      {
         return param1.pet_count;
      }
      
      override protected function get moneyName() : String
      {
         return Unify.getMoneyName("petArenaMoney");
      }
      
      public function getPetHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         return CreateComponent.getPetHeadByResourceId(param1,param2);
      }
   }
}

