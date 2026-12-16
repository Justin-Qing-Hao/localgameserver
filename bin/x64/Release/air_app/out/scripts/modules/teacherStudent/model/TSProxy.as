package modules.teacherStudent.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.TSManager;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class TSProxy extends RequestProxy
   {
      
      public static const NAME:String = "TSProxy";
      
      public static const TIME_RECOMMEND:String = "TSProxy-getRecommend";
      
      public static const TIME_CHECK_STUDENT:String = "TSProxy-check-student";
      
      public static const TIME_INFO:String = "TSProxy-getInfo";
      
      private static var recommendData:Object;
      
      private static var checkStudentData:Object;
      
      private static var infoData:Object;
      
      public function TSProxy(param1:String = null, param2:Object = null)
      {
         super("TSProxy",param2);
      }
      
      public function getInfo(param1:Object) : void
      {
         countdown = 10;
         if(getTimerCountDown("TSProxy-getInfo",countdown).time == countdown)
         {
            sendMessage("scene.apprenticeshipHandler.getApprenticeshipData",getInfoBack,param1);
         }
         else if(infoData)
         {
            getInfoBack(infoData);
         }
      }
      
      private function getInfoBack(param1:Object) : void
      {
         infoData = param1;
         TSManager.getIns().initData(param1);
         facade.sendNotification("INIT_INFO");
         facade.sendNotification("UPDATE_RED");
      }
      
      public function chushi(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.chushi",chushiBack,param1);
      }
      
      private function chushiBack(param1:Object) : void
      {
         TSManager.getIns().updateChushi(param1.targetId);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_POS");
      }
      
      public function lvlReward(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.getPrenticeLevelGift",lvlRewardBack,param1);
      }
      
      private function lvlRewardBack(param1:Object) : void
      {
         trace(param1);
         GiftBagManager.getIns().pushGiftId(param1.giftId);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_LEVEL_REWARD");
         facade.sendNotification("UPDATE_EFFECT");
      }
      
      public function deleteTS(param1:Object) : void
      {
         var data:Object = param1;
         againSure(0,Unify.tip(706,data.name)).backFunction = function():void
         {
            sendMessage("scene.apprenticeshipHandler.discardApprenticeship",deleteTSBack,data);
         };
      }
      
      private function deleteTSBack(param1:Object) : void
      {
         alert(0,"师徒关系已解除");
         if(param1.isMaster)
         {
            TSManager.getIns().initData(param1);
            facade.sendNotification("DELETE_TEACHER");
         }
         else
         {
            TSManager.getIns().deleteStudent(param1.targetId);
            facade.sendNotification("DELETE_STUDENT");
         }
      }
      
      public function applyTeacher(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.apprentice",applyTeacherBack,param1);
      }
      
      private function applyTeacherBack(param1:Object) : void
      {
         alert(707,"拜师成功");
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_DATA");
      }
      
      public function getRecommend(param1:Object) : void
      {
         countdown = 60;
         if(getTimerCountDown("TSProxy-getRecommend",countdown).time == countdown)
         {
            sendMessage("scene.apprenticeshipHandler.getMasterRecommendList",getRecommendBack,param1);
         }
         else if(recommendData)
         {
            getRecommendBack(recommendData);
         }
      }
      
      private function getRecommendBack(param1:Object) : void
      {
         recommendData = param1;
         facade.sendNotification("UPDATE_RECOMMEND",param1.list);
      }
      
      public function toRecommend(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.toSystemRecommend",toRecommendBack,param1);
      }
      
      private function toRecommendBack(param1:Object) : void
      {
         alert(709,"上推荐成功");
      }
      
      public function studentList(param1:Object) : void
      {
         countdown = 15;
         if(getTimerCountDown("TSProxy-check-student",countdown).time == countdown)
         {
            sendMessage("scene.apprenticeshipHandler.getApprenticeRequest",studentListBack,param1);
         }
         else if(checkStudentData)
         {
            studentListBack(checkStudentData);
         }
      }
      
      private function studentListBack(param1:Object) : void
      {
         checkStudentData = param1;
         facade.sendNotification("UPDATE_CHECK_STUDENT",param1.list);
      }
      
      public function doApplyStudent(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.processApprenticeRequest",doApplyStudentBack,param1);
      }
      
      private function doApplyStudentBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(param1.isAgree)
         {
            alert(710,"收徒成功");
            TSManager.getIns().initData(param1);
            facade.sendNotification("ADD_STUDENT");
         }
         else if(param1.targetId > 0)
         {
            alert(711,"拒绝对方");
         }
         else
         {
            alert(712,"全部拒绝");
         }
         var _loc2_:Number = Number(param1.targetId);
         if(_loc2_ == 0)
         {
            checkStudentData.list = [];
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < checkStudentData.list.length)
            {
               _loc3_ = checkStudentData.list[_loc4_];
               if(_loc3_.uid == _loc2_)
               {
                  checkStudentData.list.splice(_loc4_,1);
                  break;
               }
               _loc4_++;
            }
         }
         facade.sendNotification("REMOVE_CHECK_STUDENT",checkStudentData.list);
      }
      
      public function notice(param1:Object) : void
      {
         infoData.my.notice = param1.notice;
         sendMessage("scene.apprenticeshipHandler.changeNotice",noticeBack,param1);
      }
      
      private function noticeBack(param1:Object) : void
      {
         alert(713,"修改成功");
      }
      
      public function manifesto(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.setManifesto",manifestoBack,param1);
      }
      
      private function manifestoBack(param1:Object) : void
      {
         alert(714,"修改成功");
      }
      
      public function message(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.leaveWord",messageBack,param1);
      }
      
      private function messageBack(param1:Object) : void
      {
         var _loc3_:int = 0;
         EveryDaySetting.getIns().initData(param1);
         TSManager.getIns().updateData(param1);
         facade.sendNotification("UPDATE_MESSAGE");
         var _loc2_:Array = ["myTeacher","myStudent"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            TSManager.getIns().setRedNote(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function removeMessage(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.deleteLeaveWord",removeMessageBack,param1);
      }
      
      private function removeMessageBack(param1:Object) : void
      {
         TSManager.getIns().updateData(param1);
      }
      
      public function openPos(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.addApprenticeCnt",openPosBack,param1);
      }
      
      private function openPosBack(param1:Object) : void
      {
         this.alert(0,"成功解锁");
         TSManager.getIns().updateData(param1);
         facade.sendNotification("UPDATE_POS");
      }
      
      public function teach(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.giveLessons",teachBack,param1);
      }
      
      private function teachBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         TSManager.getIns().updateData(param1);
         facade.sendNotification("UPDATE_TEACH_LEARN");
         facade.sendNotification("UPDATE_EFFECT");
      }
      
      public function learn(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.getBuffer",learnBack,param1);
      }
      
      private function learnBack(param1:Object) : void
      {
         trace(param1);
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         TSManager.getIns().updateData(param1);
         facade.sendNotification("UPDATE_TEACH_LEARN");
         facade.sendNotification("UPDATE_EFFECT");
      }
      
      public function teacherMoneyReward(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.getTeacherMoneyReward",teacherMoneyRewardBack,param1);
      }
      
      private function teacherMoneyRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         TSManager.getIns().setTeacherMoneyReward(param1.teacherMoneyReward);
         facade.sendNotification("UPDATE_BOSS");
      }
   }
}

