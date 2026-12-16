package com.ywxgame.models.vo.union
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.UnionWarHelperVo;
   import modules.utils.Unify;
   
   public class UnionWarVo
   {
      
      public var leagueWarApplyNum:int;
      
      private var _helpVo:UnionWarHelperVo;
      
      private var _data:Object;
      
      private var _enemyCamp:int;
      
      private var _enemyScore:int;
      
      public function UnionWarVo()
      {
         super();
      }
      
      public function get state() : int
      {
         return _data.state;
      }
      
      public function get unionWar() : int
      {
         return _data.unionWar;
      }
      
      public function get leaderId() : Number
      {
         return _data.leaderId;
      }
      
      public function get myCamp() : int
      {
         return _data.camp;
      }
      
      public function get enemyCamp() : int
      {
         return this._enemyCamp;
      }
      
      public function get enemyScore() : int
      {
         return _enemyScore;
      }
      
      public function get staff() : Array
      {
         return _data.staff;
      }
      
      public function get date_apply() : Array
      {
         return _data.schedule.apply;
      }
      
      public function get date_jingxuan() : Array
      {
         return _data.schedule.jingxuan;
      }
      
      public function get date_vote() : Array
      {
         return _data.schedule.vote;
      }
      
      public function get date_build() : Array
      {
         return _data.schedule.build;
      }
      
      public function get date_explore() : Array
      {
         return _data.schedule.explore;
      }
      
      public function get date_war() : Array
      {
         return _data.schedule.war || [0,0];
      }
      
      public function get date_delReport() : Array
      {
         return _data.schedule.delReport || [0,0];
      }
      
      public function get curSession() : int
      {
         return this._data.curSession;
      }
      
      public function buildFromObject(param1:Object) : void
      {
         _data = param1;
      }
      
      public function get helpVo() : UnionWarHelperVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"UnionWarHelper");
         }
         return _helpVo;
      }
      
      public function setEnemy(param1:Object) : void
      {
         this._enemyCamp = param1.camp;
         this._enemyScore = param1.enemyScore;
         if(GameData.isRelease == false)
         {
            SimpleTextLog.getIns().log("setEnemyCamp=" + JSON.stringify(param1));
         }
      }
      
      public function get leagueWarApply() : Boolean
      {
         return UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarApply == 1;
      }
      
      public function get leagueWarCampaign() : Boolean
      {
         return UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarCampaign == 1;
      }
      
      public function get leagueWarVote() : Boolean
      {
         return UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarVote == 1;
      }
      
      public function get myUnionId() : *
      {
         return UnionManager.getIns().myUnionInfo.id;
      }
      
      public function isLeader() : Boolean
      {
         return UserModelManager.getIns().getCurretPlayerInfo().uid == this.leaderId;
      }
      
      public function isManager() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.staff.length)
         {
            this.staff[_loc1_] = Number(this.staff[_loc1_]);
            _loc1_++;
         }
         return this.staff.indexOf(UserModelManager.getIns().getCurretPlayerInfo().uid) > -1;
      }
      
      public function isExploreSate() : Boolean
      {
         return isInOpenTime(this.date_explore);
      }
      
      public function isBuildState() : Boolean
      {
         return isInOpenTime(this.date_build);
      }
      
      private function isInOpenTime(param1:Array, param2:Array = null) : Boolean
      {
         var _loc4_:Number = GameData.serverTime;
         var _loc3_:Boolean = true;
         if(_loc4_ < param1[0] || _loc4_ > param1[1])
         {
            _loc3_ = false;
            if(param2)
            {
               _loc3_ = true;
               if(_loc4_ < param2[0] || _loc4_ > param2[1])
               {
                  _loc3_ = false;
               }
            }
         }
         if(_loc3_)
         {
         }
         return _loc3_;
      }
   }
}

