package com.ywxgame.models.vo.union
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionVo;
   import modules.utils.Unify;
   
   public class MyUnionVo extends VoBasic
   {
      
      public var id:String;
      
      public var name:String;
      
      public var leaderName:String;
      
      public var leaderId:Number;
      
      public var announcement:String;
      
      public var rank:int;
      
      public var level:int;
      
      public var exp:int;
      
      public var comsume:int;
      
      public var userNum:int;
      
      public var numMax:int;
      
      public var status:int;
      
      public var job:int;
      
      public var camp:int;
      
      public var unionMemberVos:Array = [];
      
      public var unionMemberSelfVo:UnionMemberVo;
      
      public var unionVo:UnionVo;
      
      public var password:int = 0;
      
      public var rolePower:int = 0;
      
      public var roleLevel:int = 0;
      
      public var autoAdd:int = 0;
      
      public var weekDevote:Object = {};
      
      public var reDevoteCount:int = 0;
      
      public var bossCopySetting:Object = {};
      
      public var bossVersion:int = 0;
      
      public var bossCopyStatus:int;
      
      public var bossCopyBeginTime:Number = -1;
      
      public var serverTime:Number;
      
      public var remainTime:Number;
      
      public var recommendTime:Number = 0;
      
      public var jobSetting:Object;
      
      public function MyUnionVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc3_:UnionMemberVo = null;
         super.buildFromObject(param1);
         for(var _loc2_:String in param1.users)
         {
            _loc4_ = param1.users[_loc2_];
            _loc3_ = new UnionMemberVo();
            _loc3_.buildFromObject(_loc4_);
            _loc3_.buildFromObject(_loc4_.data);
            unionMemberVos.push(_loc3_);
            if(_loc4_.job == 0)
            {
               leaderName = _loc3_.name;
            }
            if(_loc3_.uid == GameData.uid)
            {
               job = _loc3_.job;
               unionMemberSelfVo = _loc3_;
            }
         }
         Unify.arraySortByParams(unionMemberVos,["totalDevote","power"],true);
         setHostPos();
         userNum = unionMemberVos.length;
         unionVo = ItemVoManager.getIns().getConfigVoById(level,"Union") as UnionVo;
         comsume = unionVo.consumeUnionDevote;
         numMax = unionVo.numMax;
         if(announcement == "")
         {
            announcement = "这个盟主有点懒";
         }
         reDevoteCount = EveryWeekSetting.getIns().devote["count"] || 0;
         remainTime = bossCopyBeginTime - serverTime;
         remainTime = remainTime > 0 ? remainTime : 0;
         UnionManager.getIns().bossCopyStatus = bossCopyStatus;
      }
      
      private function setHostPos() : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionMemberVo = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < unionMemberVos.length)
         {
            _loc2_ = unionMemberVos[_loc3_];
            if(_loc2_.job != 5)
            {
               _loc1_.push(_loc2_);
               unionMemberVos.splice(_loc3_--,1);
            }
            _loc3_++;
         }
         Unify.arraySortByParam(_loc1_,"job");
         unionMemberVos = _loc1_.concat(unionMemberVos);
      }
      
      public function updateExp(param1:int) : void
      {
         var _loc3_:UnionMemberVo = null;
         var _loc2_:int = 0;
         exp += param1;
         _loc2_ = 0;
         while(_loc2_ < unionMemberVos.length)
         {
            _loc3_ = unionMemberVos[_loc2_];
            if(_loc3_.uid == GameData.uid)
            {
               _loc3_.totalDevote += param1;
            }
            _loc2_++;
         }
      }
      
      public function get campName() : String
      {
         var _loc1_:Array = ["无","青龙","白虎","朱雀","玄武"];
         return _loc1_[camp];
      }
      
      public function get moneyProgress() : String
      {
         return exp + "/" + unionVo.exp;
      }
      
      public function get manProgress() : String
      {
         return userNum + "/" + numMax;
      }
      
      public function get rankName() : *
      {
         return rank == 0 ? "无" : rank;
      }
      
      public function get hasRecommendTime() : Boolean
      {
         return recommendTime > serverTime;
      }
      
      public function get recommendRemainTime() : Number
      {
         return Math.max(recommendTime,serverTime);
      }
      
      public function getRecommendTime(param1:int, param2:Number = 0) : String
      {
         var _loc3_:String = "";
         if(param1 == 1)
         {
            _loc3_ = DateModelManager.getIns().getRemainDayAndTime(recommendRemainTime + param2);
         }
         else
         {
            _loc3_ = "截止时间：" + DateModelManager.getIns().getFullDateTimeHz(recommendRemainTime + param2);
         }
         return _loc3_;
      }
   }
}

