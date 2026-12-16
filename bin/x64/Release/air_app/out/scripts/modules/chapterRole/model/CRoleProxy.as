package modules.chapterRole.model
{
   import models.constants.Const;
   import models.managers.ChapterRoleManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import modules.task.model.TaskProxy;
   
   public class CRoleProxy extends TaskProxy
   {
      
      public static const NAME:String = "CRoleProxy";
      
      private var isBatch:Boolean;
      
      private var _keyData:Object;
      
      public function CRoleProxy(param1:String = null, param2:Object = null)
      {
         super("CRoleProxy",param2);
      }
      
      public function fight(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.beginChapterDungeon",fightBack,param1);
      }
      
      private function fightBack(param1:Object) : void
      {
         CommandModelManager.goToBattle(param1.dungeonId,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
      }
      
      public function selectFabao(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.activeAmulet",selectFabaoBack,param1);
      }
      
      private function selectFabaoBack(param1:Object) : void
      {
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("OPEN_CR_FB_ATTR");
      }
      
      public function upgardeFabao(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.upgradeAmulet",upgardeFabaoBack,param1);
      }
      
      private function upgardeFabaoBack(param1:Object) : void
      {
         this.alert(0,"升级成功");
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FB");
      }
      
      public function activeTalent(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.activeTalent",activeTalentBack,param1);
      }
      
      private function activeTalentBack(param1:Object) : void
      {
         this.alert(0,"激活成功");
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FB");
      }
      
      public function upgardeTalent(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.upgradeTalent",upgardeTalentBack,param1);
      }
      
      private function upgardeTalentBack(param1:Object) : void
      {
         this.alert(0,"升级成功");
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FB");
      }
      
      public function faoBaoReset(param1:*) : void
      {
         sendMessage("scene.chapterRoleHandler.resetAmulet",faoBaoResetBack,param1);
      }
      
      private function faoBaoResetBack(param1:Object) : void
      {
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CLOSE_FB_ATTR");
      }
      
      public function buyWelfare() : void
      {
         sendMessage("scene.chapterRoleHandler.unlockSpecialReward",buyWelfareBack,{});
      }
      
      protected function buyWelfareBack(param1:Object) : void
      {
         ChapterRoleManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_MAIN");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.getStarReward",getRewardBack,param1);
      }
      
      protected function getRewardBack(param1:Object) : void
      {
         ChapterRoleManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_RED");
      }
      
      public function setIsMoreUpgrade(param1:Boolean) : void
      {
         isBatch = param1;
      }
      
      public function getIsMoreUpgrade() : Boolean
      {
         return isBatch;
      }
      
      public function learnUpgrade(param1:Object) : void
      {
         isBatch = false;
         sendMessage("scene.chapterRoleHandler.upgradeSkill",learnUpgradeBack,param1);
      }
      
      public function moreUpgrade(param1:Object) : void
      {
         isBatch = true;
         sendMessage("scene.chapterRoleHandler.upgradeSkill",learnUpgradeBack,param1,alwayCallBack);
      }
      
      private function alwayCallBack(param1:Object) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification(Const.CANCEL_BATCH);
         }
      }
      
      private function learnUpgradeBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM",param1.skillId);
         if(param1.level == 1)
         {
         }
         playEffect("chapterRole","s1");
      }
      
      public function resetSkill(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.resetSkill",resetSkillBack,{});
      }
      
      protected function resetSkillBack(param1:Object) : void
      {
         var _loc4_:Object = param1.chapter.role.skill;
         var _loc3_:Object = {"value":{}};
         var _loc5_:int = 1;
         for(var _loc2_:String in _loc4_)
         {
            if(_loc4_[_loc2_] == 1)
            {
               _loc3_.value["skill" + _loc5_++] = _loc2_;
            }
         }
         param1.chapter.keyboard = _loc3_;
         setKeyBoardSave({"keyboard":_loc3_});
         ChapterRoleManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("RESET_SKILL");
      }
      
      public function setKeyBoardSave(param1:Object) : void
      {
         this._keyData = param1.keyboard;
         sendMessage("scene.chapterRoleHandler.setKeyboard",setKeyBoardSaveBack,param1);
      }
      
      private function setKeyBoardSaveBack(param1:Object) : void
      {
         ChapterRoleManager.getIns().initData(param1);
         if(param1.code == 200)
         {
            ChapterRoleManager.getIns().updateKeyBoard(this._keyData);
         }
      }
      
      override protected function commitBack(param1:Object) : void
      {
         super.commitBack(param1);
         facade.sendNotification("UPDATE_TASK");
         facade.sendNotification("UPDATE_RED");
      }
   }
}

