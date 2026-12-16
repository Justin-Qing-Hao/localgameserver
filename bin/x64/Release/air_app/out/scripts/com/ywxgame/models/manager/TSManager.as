package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.RoleIconVo;
   import models.vo.module.TeacherConditionVo;
   import models.vo.module.TeacherLearnVo;
   import models.vo.module.TeacherVo;
   import modules.teacherStudent.model.UserDataVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class TSManager extends Singleton
   {
      
      private var myStudent:Object;
      
      private var myTeacher:Object;
      
      private var manifesto:Object;
      
      private var teacherVo:TeacherVo;
      
      private var myStudentVos:Array = [];
      
      private var myBrotherVos:Array = [];
      
      private var myTeacherUid:Number = 0;
      
      private var mySelf:UserDataVo;
      
      public var myTeacherLiking:int = 0;
      
      public var myTeacherLikingAll:int = 0;
      
      public var myStudentLiking:int = 0;
      
      private var room:Object;
      
      private var teacherMoneyReward:Object;
      
      private var simpleData:Object;
      
      private var messageKey:String = "retNote";
      
      public function TSManager()
      {
         super();
      }
      
      public static function getIns() : TSManager
      {
         return Singleton.getIns(TSManager);
      }
      
      public function initSimpleData(param1:Object) : void
      {
         simpleData = param1;
      }
      
      public function initData(param1:Object) : void
      {
         if(teacherVo == null)
         {
            teacherVo = Unify.vo(1,"Teacher") as TeacherVo;
         }
         myStudent = null;
         myTeacher = null;
         myTeacherUid = 0;
         this.updateData(param1);
         if(param1.hasOwnProperty("manifesto"))
         {
            manifesto = param1.manifesto;
         }
      }
      
      public function setTeacherUid(param1:Number) : void
      {
         myTeacherUid = param1;
      }
      
      public function setTeacherMoneyReward(param1:Object) : void
      {
         teacherMoneyReward = param1;
      }
      
      public function getTeacherMoneyReward() : Object
      {
         return teacherMoneyReward;
      }
      
      public function updateData(param1:*) : void
      {
         if(param1.hasOwnProperty("my"))
         {
            myStudent = param1.my;
            this.initMyStudentVos();
         }
         if(param1.hasOwnProperty("master"))
         {
            myTeacher = param1.master;
            this.initMyBrotherVos();
            setTeacherUid(myTeacher.uid);
            room = myTeacher.setting.room;
         }
      }
      
      private function initMyStudentVos() : void
      {
         var _loc3_:UserDataVo = null;
         var _loc2_:int = 0;
         myStudentLiking = 0;
         if(myStudent.userdata)
         {
            myStudentVos = [];
            for(var _loc1_:String in myStudent.userdata)
            {
               _loc3_ = new UserDataVo();
               _loc3_.buildFromObject(myStudent.userdata[_loc1_]);
               myStudentVos.push(_loc3_);
            }
         }
         _loc2_ = 0;
         while(_loc2_ < myStudentVos.length)
         {
            _loc3_ = myStudentVos[_loc2_];
            _loc3_.buildFromObject(myStudent.apprentice[_loc3_.uid]);
            myStudentLiking += _loc3_.liking;
            _loc2_++;
         }
         Unify.arraySortByParam(myStudentVos,"createTime");
      }
      
      private function initMyBrotherVos() : void
      {
         var _loc3_:UserDataVo = null;
         var _loc2_:int = 0;
         myTeacherLiking = 0;
         myTeacherLikingAll = 0;
         if(myTeacher.userdata)
         {
            myBrotherVos = [];
            for(var _loc1_:String in myTeacher.userdata)
            {
               _loc3_ = new UserDataVo();
               _loc3_.buildFromObject(myTeacher.userdata[_loc1_]);
               myBrotherVos.push(_loc3_);
            }
         }
         _loc2_ = 0;
         while(_loc2_ < myBrotherVos.length)
         {
            _loc3_ = myBrotherVos[_loc2_];
            _loc3_.buildFromObject(myTeacher.apprentice[_loc3_.uid]);
            if(_loc3_.uid == GameData.uid)
            {
               myTeacherLiking = _loc3_.liking;
               mySelf = _loc3_;
            }
            myTeacherLikingAll += _loc3_.liking;
            _loc2_++;
         }
         Unify.arraySortByParam(myBrotherVos,"createTime");
      }
      
      public function get hasTeacher() : Boolean
      {
         return myTeacher != null;
      }
      
      public function get hasStudent() : Boolean
      {
         return myStudentVos.length > 0;
      }
      
      public function get findTeacherSay() : String
      {
         return manifesto.prenticeDesc;
      }
      
      public function get findStudentSay() : String
      {
         return manifesto.masterDes;
      }
      
      public function get teacherUid() : Number
      {
         return myTeacherUid;
      }
      
      public function get helpVo() : TeacherVo
      {
         return teacherVo;
      }
      
      public function get brotherVos() : Array
      {
         return myBrotherVos;
      }
      
      public function get maxBrothers() : int
      {
         return myTeacher.maxApprenticeCnt;
      }
      
      public function get studentVos() : Array
      {
         return myStudentVos;
      }
      
      public function get maxStudents() : int
      {
         return myStudent.maxApprenticeCnt;
      }
      
      public function deleteStudent(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserDataVo = null;
         _loc3_ = 0;
         while(_loc3_ < myStudentVos.length)
         {
            _loc2_ = myStudentVos[_loc3_];
            if(_loc2_.uid == param1)
            {
               myStudentVos.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function getClassmate(param1:UserDataVo) : int
      {
         var _loc3_:Array = ["师 兄","师 弟","师 姐","师 妹","自 己"];
         var _loc5_:int = int(String(param1.charId).substr(3));
         var _loc4_:RoleIconVo = Unify.vo(2000 + _loc5_,"RoleIcon");
         var _loc2_:int = _loc4_.sex == 1 ? 0 : 2;
         if(param1.createTime > mySelf.createTime)
         {
            _loc2_++;
         }
         if(param1.uid == mySelf.uid)
         {
            _loc2_ = 4;
         }
         return _loc2_ + 1;
      }
      
      public function get canHasStudent() : Boolean
      {
         var _loc1_:TeacherConditionVo = Unify.vo(1,"TeacherCondition") as TeacherConditionVo;
         if(UserModelManager.getIns().playerUserVo1.level < _loc1_.level)
         {
            CreateComponent.createAutoWarnBar("等级不足");
            return false;
         }
         if(FightPowerManager.getIns().p1CurrentFight < _loc1_.power)
         {
            CreateComponent.createAutoWarnBar("战力不足");
            return false;
         }
         return true;
      }
      
      public function updateChushi(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserDataVo = null;
         _loc3_ = 0;
         while(_loc3_ < myStudentVos.length)
         {
            _loc2_ = myStudentVos[_loc3_];
            if(_loc2_.uid == param1)
            {
               _loc2_.chushi = true;
            }
            _loc3_++;
         }
      }
      
      public function get teacherLearnVo() : TeacherLearnVo
      {
         var _loc2_:TeacherLearnVo = null;
         var _loc1_:Array = Unify.vos("TeacherLearn");
         Unify.arraySortByParam(_loc1_,"id");
         for each(_loc2_ in _loc1_)
         {
            if(myTeacherLikingAll <= _loc2_.likingAll)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get hasLevelReward() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc5_:Array = Unify.vos("TeacherReward");
         for each(var _loc4_:Object in _loc5_)
         {
            if(_loc4_.type == 1)
            {
               _loc2_ = GiftBagManager.getIns().hasGiftById(_loc4_.id);
               if(_loc2_ == false)
               {
                  _loc3_ = Unify.playerLevel >= _loc4_.level;
                  _loc1_ = myTeacherLiking >= _loc4_.liking;
                  return _loc3_ && _loc1_;
               }
            }
         }
         return false;
      }
      
      public function get myTeacherNotice() : String
      {
         return myTeacher.notice || "师傅很懒什么门规都没写";
      }
      
      public function get myStudentNotice() : String
      {
         return myStudent.notice || "师傅很懒什么门规都没写";
      }
      
      public function get myTeacherLogs() : Array
      {
         return myTeacher.logs || [];
      }
      
      public function get myStudentLogs() : Array
      {
         return myStudent.logs || [];
      }
      
      public function get myTeacherMessages() : Array
      {
         return myTeacher.messages || [];
      }
      
      public function get myStudentMessages() : Array
      {
         return myStudent.messages || [];
      }
      
      public function get myTeacherGiveLesson() : Boolean
      {
         return true;
      }
      
      public function get myStudentGiveLesson() : Boolean
      {
         return myStudent.isGiveLesson;
      }
      
      public function get teacherChallengeWeekNum() : int
      {
         return helpVo.teacherChallengeWeekNum - EveryWeekSetting.getIns().teacherChallengeWeekNum;
      }
      
      public function get studentChallengeWeekNum() : int
      {
         return helpVo.studentChallengeWeekNum - EveryWeekSetting.getIns().studentChallengeWeekNum;
      }
      
      public function get roomId() : String
      {
         if(room)
         {
            return room.roomId;
         }
         return "";
      }
      
      public function get dungeonId() : int
      {
         if(room)
         {
            return room.dungeonId;
         }
         return 0;
      }
      
      public function set roomData(param1:Object) : void
      {
         this.room = param1;
      }
      
      public function get hasWarn() : Boolean
      {
         if(simpleData)
         {
            if(simpleData.my)
            {
               if(simpleData.my.apprenticeCnt > 0 && EveryDaySetting.getIns().giveLessonCnt == 0)
               {
                  return true;
               }
            }
            if(simpleData.master)
            {
               if(EveryDaySetting.getIns().personFreeLearnNum == 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getMessageLen(param1:String) : int
      {
         var _loc2_:int = 0;
         if(param1 == "myTeacher")
         {
            if(myTeacher)
            {
               _loc2_ = int(myTeacher.messageLen || 0);
            }
         }
         else if(param1 == "myStudent")
         {
            if(myStudent)
            {
               _loc2_ = int(myStudent.messageLen || 0);
            }
         }
         return _loc2_;
      }
      
      public function setRedNote(param1:String) : void
      {
         var _loc2_:int = getMessageLen(param1);
         LocalDataManager.getIns().initData(messageKey + GameData.uid);
         LocalDataManager.getIns().writeData(param1,_loc2_);
         Unify.sendNotification("UPDATE_RED");
      }
      
      public function getRedNote(param1:String) : Boolean
      {
         var _loc3_:int = getMessageLen(param1);
         LocalDataManager.getIns().initData(messageKey + GameData.uid);
         var _loc4_:Object = LocalDataManager.getIns().readData;
         var _loc2_:int = _loc4_[param1] | 0;
         if(hasTeacher && param1 == "myTeacher")
         {
            return _loc2_ != _loc3_;
         }
         if(hasStudent && param1 == "myStudent")
         {
            return _loc2_ != _loc3_;
         }
         return false;
      }
   }
}

