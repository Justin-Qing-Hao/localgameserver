package modules.skill.model
{
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.SeverStoreManager;
   import controllers.ClickRoleHead;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.SkillInitVo;
   import modules.utils.Unify;
   
   public class SkillChangeProxy extends RequestProxy
   {
      
      public static const NAME:String = "SkillChangeProxy";
      
      private var isBatch:Boolean;
      
      public function SkillChangeProxy(param1:String = null, param2:Object = null)
      {
         super("SkillChangeProxy",param2);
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
         sendMessage("scene.skillHandler.skillUpgrade",learnUpgradeBack,param1);
         facade.sendNotification(Const.NEXT_GUIDE);
      }
      
      public function moreUpgrade(param1:Object) : void
      {
         isBatch = true;
         sendMessage("scene.skillHandler.skillUpgrade",learnUpgradeBack,param1,alwayCallBack);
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
         var _loc2_:int = int(param1.index);
         var _loc3_:Object = {};
         _loc3_[param1.skillId] = param1.level;
         userVo(_loc2_).updateSkill(_loc3_);
         facade.sendNotification("UPDATE_ITEM",param1.skillId);
         if(param1.level == 1)
         {
            facade.sendNotification("CMD_AUTO_SET_KEYBOARD",{
               "userVo":userVo(_loc2_),
               "skillId":param1.skillId
            });
         }
         facade.sendNotification(Const.NF_CHANGE_SKILL,ClickRoleHead.userVo);
         playEffect("skill","s1");
      }
      
      public function changeJob(param1:Object) : void
      {
         sendMessage("scene.characterHandler.changeJob",changeJobBack,param1);
      }
      
      private function changeJobBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         updateConfigResetSkill(param1);
         facade.sendNotification("UPDATE_CHANGE_JOB");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      private function userVo(param1:int) : UserVO
      {
         if(param1 == 0)
         {
            return UserModelManager.getIns().playerUserVo1;
         }
         return UserModelManager.getIns().playerUserVo2;
      }
      
      public function removeSkill(param1:Object) : void
      {
         var skillLev:int;
         var id:String;
         var vo:SkillConfigVO;
         var num:int;
         var data:Object = param1;
         if(GameData.playerPos == "battle")
         {
            alert(0,"不能在副本中重置");
            return;
         }
         skillLev = 0;
         for(id in ClickRoleHead.userVo.getAllSkillConfig())
         {
            vo = ClickRoleHead.userVo.getAllSkillConfig()[id];
            if(vo.skillType == 1)
            {
               if(vo.level > 0)
               {
                  skillLev = vo.level;
                  break;
               }
            }
         }
         if(skillLev == 0)
         {
            alert(0,"技能都为0不需要重置");
            return;
         }
         num = BagModelManager.getIns().getUseItemNumById(CommonConfig.skillResetItem);
         if(num > 0)
         {
            againSure(191).backFunction = (function():*
            {
               var sure:Function;
               return sure = function():void
               {
                  sendMessage("scene.characterHandler.resetAllSkill",removeSkillBack,{"index":ClickRoleHead.index});
               };
            })();
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.skillResetItem,
               "backFun":sendMessage,
               "params":["scene.characterHandler.resetAllSkill",removeSkillBack,{"index":ClickRoleHead.index}]
            });
         }
      }
      
      private function removeSkillBack(param1:Object) : void
      {
         updateRole(param1);
         alert(200,"重置技能成功");
      }
      
      public function removeJob(param1:Object) : void
      {
         var num:int;
         var tip:String;
         var skillVos:Vector.<SkillConfigVO>;
         var id:String;
         var vo:SkillConfigVO;
         var svo:SkillInitVo;
         var data:Object = param1;
         if(GameData.playerPos == "battle")
         {
            alert(0,"不能在副本中重置");
            return;
         }
         num = BagModelManager.getIns().getUseItemNumById(data.id);
         if(num > 0)
         {
            tip = Unify.tip(192);
            skillVos = ClickRoleHead.userVo.getAllSkillConfig();
            for(id in skillVos)
            {
               vo = skillVos[id];
               if(vo.level > 0)
               {
                  svo = Unify.vo(vo.id,"SkillInit");
                  if(svo && svo.skillGrade > 0)
                  {
                     if(ClickRoleHead.userVo.secretSkill[vo.id])
                     {
                        tip = Unify.tip(1010);
                        break;
                     }
                  }
               }
            }
            againSure(0,tip).backFunction = (function():*
            {
               var sure:Function;
               return sure = function():void
               {
                  sendMessage("scene.characterHandler.resetJob",removeJobBack,{"index":ClickRoleHead.index});
               };
            })();
         }
         else
         {
            fastBuyItem({
               "itemId":data.id,
               "backFun":sendMessage,
               "params":["scene.characterHandler.resetJob",removeJobBack,{"index":ClickRoleHead.index}]
            });
         }
      }
      
      private function removeJobBack(param1:Object) : void
      {
         alert(201,"重置职业成功");
         updateRole(param1);
      }
      
      private function updateRole(param1:Object) : void
      {
         updateConfigResetSkill(param1);
         UserModelManager.getIns().updateUserVoDefaultSKillByObject(param1.role,ClickRoleHead.userVo);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("RESET_DATA");
         var _loc2_:Object = {"key":SeverStoreManager.getIns().getKeyComplete("setKeyboard")};
         _loc2_.value = null;
         sendMessage("scene.userHandler.saveClientStore",null,_loc2_);
         _loc2_ = {"key":SeverStoreManager.getIns().getKeyComplete("setKeyboard_ds")};
         _loc2_.value = null;
         sendMessage("scene.userHandler.saveClientStore",null,_loc2_);
         SeverStoreManager.getIns().dsKeyBoard = {};
      }
      
      private function updateConfigResetSkill(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:Array = [];
         if(param1.role.secretSkill)
         {
            ClickRoleHead.userVo.updateSecretSkill(param1.role.secretSkill);
         }
         ClickRoleHead.userVo.charId = param1.role.charId;
         var _loc9_:RoleConfigVO = ManModelManager.getIns().getManById(param1.role.charId);
         for(var _loc6_:String in param1.role.skill)
         {
            _loc4_ = int(param1.role.skill[_loc6_]);
            for(var _loc5_:String in _loc9_.skills)
            {
               _loc2_ = _loc9_.skills[_loc5_];
               _loc2_.level = 0;
               _loc7_ = ["skillXp1","skillXp2","SkillPassive1","SkillPassive2"];
               if(_loc7_.indexOf(_loc5_) >= 0)
               {
                  _loc2_.level = 1;
               }
               else
               {
                  if(_loc6_ == _loc2_.id)
                  {
                     _loc2_.level = _loc4_;
                     if(_loc4_ > 0)
                     {
                        _loc3_.push([_loc6_,-1,_loc5_]);
                     }
                  }
                  if(_loc5_.indexOf("ttack") > -1)
                  {
                     _loc2_.level = 1;
                  }
               }
            }
         }
         ClickRoleHead.userVo.configVo = _loc9_;
         ClickRoleHead.userVo.updateAllSkill(param1.role.skill);
         ClickRoleHead.userVo.clearTakeSkill();
         ClickRoleHead.userVo.setTakeAttack();
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            ClickRoleHead.userVo.setTakeSkill(_loc3_[_loc8_][0],_loc3_[_loc8_][1],_loc3_[_loc8_][2]);
            _loc8_++;
         }
      }
   }
}

