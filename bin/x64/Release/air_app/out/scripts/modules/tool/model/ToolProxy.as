package modules.tool.model
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.GrowthManager;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.utils.Dictionary;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ActivityVo;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.FunctionOpenVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.ToolTopIconVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.utils.Unify;
   
   public class ToolProxy extends RequestProxy
   {
      
      public static const NAME:String = "ToolProxy";
      
      public function ToolProxy(param1:String = null, param2:Object = null)
      {
         super("ToolProxy",param2);
      }
      
      override public function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         var _loc4_:Object = null;
         switch(param1)
         {
            case "task":
            case "skill":
            case "heartMedical":
               facade.sendNotification(Const.NEXT_GUIDE);
               break;
            case "union":
               _loc4_ = checkIsPassLevelHasUnion;
               if(_loc4_.type == 0)
               {
                  alert(258);
                  return;
               }
               param2 = _loc4_.param;
         }
         super.openModule(param1,param2);
      }
      
      private function get checkIsPassLevelHasUnion() : Object
      {
         var _loc1_:FunctionOpenVo = ItemVoManager.getIns().getConfigVoById(5,"FunctionOpen") as FunctionOpenVo;
         var _loc2_:Object = {
            "type":1,
            "param":null
         };
         if(UnionManager.getIns().myUnionId != "")
         {
            _loc2_.param = "myUnion";
         }
         else if(ItemVoManager.getIns().isPassLevel(_loc1_.dungeonId))
         {
            _loc2_.type = 1;
         }
         else
         {
            _loc2_.type = 0;
         }
         return _loc2_;
      }
      
      private function checkSaveSeries(param1:Number, param2:MagicweaponVo) : Boolean
      {
         var _loc3_:MagicweaponVo = ItemVoManager.getIns().getConfigVoById(param1,"Magicweapon") as MagicweaponVo;
         return _loc3_.series == param2.series;
      }
      
      public function get checkMaigcweapon() : Boolean
      {
         var _loc7_:int = 0;
         var _loc10_:MagicweaponVo = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc8_:MagicweaponVo = null;
         var _loc2_:MagicweaponLevVo = null;
         var _loc13_:Vector.<ConsumeVo> = undefined;
         var _loc1_:int = 0;
         var _loc12_:Boolean = false;
         var _loc11_:Boolean = false;
         var _loc5_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("Magicweapon",false);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc10_ = _loc3_[_loc7_];
            _loc9_ = _loc10_.id;
            _loc11_ = false;
            if(BagModelManager.getIns().magicweapons.getItemById(_loc9_) == null)
            {
               if(_loc5_.equipments.amulet == null)
               {
                  _loc11_ = true;
                  if(UserModelManager.getIns().playerUserVo2)
                  {
                     _loc5_ = UserModelManager.getIns().playerUserVo2;
                     if(_loc5_.equipments.amulet == null)
                     {
                        _loc11_ = true;
                     }
                     else if(_loc5_.equipments.amulet.id != _loc9_)
                     {
                        _loc11_ = !checkSaveSeries(_loc5_.equipments.amulet.id,_loc10_);
                     }
                  }
               }
               else if(_loc5_.equipments.amulet.id != _loc9_)
               {
                  _loc11_ = !checkSaveSeries(_loc5_.equipments.amulet.id,_loc10_);
               }
               if(_loc3_[_loc7_].order != 1)
               {
                  _loc11_ = false;
               }
            }
            _loc6_ = 0;
            while(_loc6_ < BagModelManager.getIns().magicweapons.itemNum)
            {
               _loc4_ = BagModelManager.getIns().magicweapons.getItemVoIndex(_loc6_);
               _loc8_ = ItemVoManager.getIns().getConfigVoById(_loc4_.id,"Magicweapon") as MagicweaponVo;
               if(_loc8_.series == _loc10_.series)
               {
                  _loc11_ = false;
                  break;
               }
               _loc6_++;
            }
            if(_loc11_)
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc9_ + "_0","MagicweaponLev") as MagicweaponLevVo;
               _loc13_ = ConsumeManager.getIns().getShowValues(_loc2_);
               _loc1_ = 0;
               _loc6_ = 0;
               while(_loc6_ < _loc13_.length)
               {
                  if(_loc13_[_loc6_].hasItem)
                  {
                     _loc1_++;
                  }
                  _loc6_++;
               }
               if(_loc1_ == _loc13_.length)
               {
                  return true;
               }
            }
            _loc7_++;
         }
         return _loc12_;
      }
      
      public function get checkChangeJob() : Boolean
      {
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc1_:Boolean = checkChangeJobByUserVo(_loc2_);
         if(_loc1_ == false)
         {
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc2_ = UserModelManager.getIns().playerUserVo2;
               _loc1_ = checkChangeJobByUserVo(_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function checkChangeJobByUserVo(param1:UserVO) : Boolean
      {
         var _loc2_:ChangeJobVo = null;
         var _loc3_:ConsumeVo = null;
         if(ItemVoManager.getIns().hasConfigVoById(param1.charId,"ChangeJob"))
         {
            _loc2_ = ItemVoManager.getIns().getConfigVoById(param1.charId,"ChangeJob") as ChangeJobVo;
            if(_loc2_.roleGrade == 0 && param1.level >= _loc2_.roleLev)
            {
               if(ItemVoManager.getIns().isPassLevel(_loc2_.dungeonId))
               {
                  return true;
               }
            }
            if(_loc2_.roleGrade == 1 && param1.level >= _loc2_.roleLev)
            {
               _loc3_ = ConsumeManager.getIns().getShowValues(_loc2_)[0];
               if(_loc3_.hasItem)
               {
                  if(ItemVoManager.getIns().isPassLevel(_loc2_.dungeonId))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function get checkSkill() : Boolean
      {
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc1_:Boolean = checkSkillByUserVo(_loc2_);
         if(_loc1_ == false)
         {
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc2_ = UserModelManager.getIns().playerUserVo2;
               _loc1_ = checkSkillByUserVo(_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function checkSkillByUserVo(param1:UserVO) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Dictionary = param1.configVo.skills;
         _loc5_ = 1;
         while(_loc5_ < 15)
         {
            _loc3_ = "skill" + _loc5_;
            if(_loc2_.hasOwnProperty(_loc3_))
            {
               _loc4_ = _loc2_[_loc3_];
               if(_loc4_.level == 0)
               {
                  if(JudgmentManager.getIns().skillIsLearn(_loc4_,param1.level))
                  {
                     return true;
                  }
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public function get checkEquip() : Boolean
      {
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc1_:Boolean = checkEquipByUserVo(_loc2_);
         if(_loc1_ == false)
         {
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc2_ = UserModelManager.getIns().playerUserVo2;
               _loc1_ = checkEquipByUserVo(_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function checkEquipByUserVo(param1:UserVO) : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:Equipment = param1.equipments;
         var _loc3_:Vector.<ItemVo> = _loc2_.realEquip;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(JudgmentManager.getIns().equipIsStrong(_loc4_))
            {
               return true;
            }
            if(JudgmentManager.getIns().equipIsAdvance(_loc4_))
            {
               return true;
            }
            _loc5_++;
         }
         return false;
      }
      
      public function get checkTask() : Boolean
      {
         return JudgmentManager.getIns().checkIsHasTaskReceive();
      }
      
      public function get checkVip() : Boolean
      {
         var _loc1_:Boolean = JudgmentManager.getIns().checkIsHasVipGift();
         if(_loc1_ == false)
         {
            _loc1_ = JudgmentManager.getIns().checkIsHasVipLevelGift();
         }
         return _loc1_;
      }
      
      public function get checkWing() : Boolean
      {
         return JudgmentManager.getIns().wingIsUpgarde();
      }
      
      public function get checkFairy() : Boolean
      {
         return JudgmentManager.getIns().fairyIsUpgarde();
      }
      
      public function get checkHeartMedical() : Boolean
      {
         return JudgmentManager.getIns().checkHeartMedical();
      }
      
      public function get checkFormation() : Boolean
      {
         return JudgmentManager.getIns().formationIsEquip();
      }
      
      public function get checkHalo() : Boolean
      {
         return JudgmentManager.getIns().checkHalo();
      }
      
      public function openCityOutSelect() : void
      {
         var _loc2_:int = UserModelManager.getIns().currentSceneId;
         var _loc1_:SceneConfigVO = ItemVoManager.getIns().getSceneConfigVo(_loc2_);
         if(_loc1_.outside == 1)
         {
            facade.sendNotification("CMD_SELECT_CITY_DIALOG");
         }
      }
      
      public function getChangeTime(param1:ActivityVo) : ActivityVo
      {
         var _loc9_:Date = null;
         var _loc4_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc8_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:ToolTopIconVo = null;
         if(param1.btnName == null)
         {
            return param1;
         }
         if(param1.btnName == "newPlayerTask")
         {
            _loc4_ = DateModelManager.getIns().isTimeWithin(param1.showShelfTime,param1.showUnderTime);
            if(_loc4_ == false)
            {
               _loc9_ = DateModelManager.getIns().getDateByTime(TaskManager.getIns().newPlayerStartTime);
               _loc3_ = NewPlayerTaskProxy.totalDay;
               _loc9_.time += _loc3_ * DateModelManager.getIns().oneDayMillisecond - 1000;
               param1.showShelfTime = DateModelManager.getIns().getFullDatetimeOther(TaskManager.getIns().newPlayerStartTime);
               param1.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(_loc9_.time);
            }
            if(GrowthManager.getIns().isNewPlay)
            {
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
         }
         else if(param1.btnName == "oldPlayerReturn")
         {
            if(OldPlayerReturnManager.getIns().isOldPlayer)
            {
               _loc2_ = OldPlayerReturnManager.getIns().startTime;
               _loc10_ = OldPlayerReturnManager.getIns().endTime;
               param1.showShelfTime = DateModelManager.getIns().getFullDatetimeOther(_loc2_);
               param1.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(_loc10_);
            }
         }
         else if(param1.btnName == "dailyTask")
         {
            _loc8_ = RecordUserManager.getIns().currentRecordVo.createTime > CommonConfig.dailyTaskCloseTime;
            _loc5_ = RecordUserManager.getIns().currentRecordVo.createTime < CommonConfig.dailyTaskSpecialBeginTime;
            if(_loc8_ || _loc5_)
            {
               param1.showShelfTime = "2000/1/1-23:59:59";
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
            else
            {
               _loc10_ = DailyTaskManager.getIns().overTime;
               _loc6_ = DateModelManager.getIns().getTimeNumByTimeStr(param1.showUnderTime);
               param1.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(_loc10_);
               if(GrowthManager.getIns().isNewPlay3Month)
               {
                  param1.showUnderTime = "2000/1/1-23:59:59";
               }
            }
         }
         else if(param1.btnName == "holidayWelfare")
         {
            if(RecordUserManager.getIns().currentRecordVo.createTime > HWManager.getIns().closeTime)
            {
               param1.showShelfTime = "2000/1/1-23:59:59";
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
         }
         else if(param1.btnName == "oldRecord")
         {
            if(OldRecordReturnManager.getIns().isOldRecord == 0)
            {
               param1.showShelfTime = "2000/1/1-23:59:59";
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
            else
            {
               _loc10_ = OldRecordReturnManager.getIns().expiredTime;
               param1.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(_loc10_);
            }
         }
         else if(param1.btnName.indexOf("whiteDragonTask") == 0)
         {
            _loc10_ = Number(Unify.player.whiteDragon.expiredTime);
            param1.showUnderTime = DateModelManager.getIns().getFullDatetimeOther(_loc10_);
         }
         else if(param1.btnName == "btn_7tdl")
         {
            if(ActivityManager.getIns().isNewLandingReward)
            {
               param1.showShelfTime = "2000/1/1-23:59:59";
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
         }
         else if(param1.btnName == "growthChallenge")
         {
            param1.showShelfTime = "2000/1/1-23:59:59";
            if(GrowthManager.getIns().isNewPlay3Month)
            {
               param1.showUnderTime = "3000/1/1-23:59:59";
               if(GrowthManager.getIns().isClose)
               {
                  param1.showUnderTime = "2000/1/1-23:59:59";
               }
            }
            else
            {
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
         }
         else if(param1.btnName == "vote")
         {
            _loc7_ = Unify.vo(137,"ToolTopIcon");
            if(!_loc7_.judgeCondition)
            {
               param1.showUnderTime = "2000/1/1-23:59:59";
            }
         }
         return param1;
      }
   }
}

