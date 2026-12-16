package models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class PlayerInfoVO extends VoBasic
   {
      
      public var createTime:String;
      
      public var from:String;
      
      public var lastLoginTime:Number;
      
      public var loginCount:int;
      
      public var name:String;
      
      public var records:Vector.<RecordVO>;
      
      public var vipExp:int;
      
      public var vipLevel:int;
      
      public var _id:String;
      
      public var sceneId:int;
      
      private var _p1:UserVO;
      
      private var _p2:UserVO;
      
      public var pNum:int = 1;
      
      public var pMode:int;
      
      public var teamId:int;
      
      public var skillPoint:int;
      
      public var uid:Number;
      
      public var pointTicket:Number;
      
      public var yuanbao:Number;
      
      public var spirit:Number;
      
      public var energy:Number;
      
      public var arenaMoney:Number;
      
      public var petArenaMoney:Number;
      
      public var petBtlM:Number;
      
      public var fairyMoney:Number;
      
      public var rechargeMoney:Number;
      
      public var rechargeMoney2:Number;
      
      public var totalRechargeMoney:Number;
      
      public var yuanxiaoMoney:Number;
      
      public var workersMoney:Number;
      
      public var teacherMoney:Number;
      
      public var studentMoney:Number;
      
      public var sweepEnergy:Number;
      
      public var trialStone:Number;
      
      public var jingshu:Number;
      
      public var lingyu:Number;
      
      public var gutou:Number;
      
      public var quxiefu:Number;
      
      public var petLeitaiPoint:Number;
      
      public var petJingcaiPoint:Number;
      
      public var achievementPoints:Number;
      
      public var achievement:Object;
      
      public var whiteDragon:Object;
      
      public var arenaWinNumTotal:int;
      
      public var petArenaWinNumTotal:int;
      
      public var horseListVo:*;
      
      public var petListVo:*;
      
      public var taskListVo:*;
      
      public var wingListVo:*;
      
      public var additionalGem:int;
      
      public var arenaChallengeNum:int;
      
      public var petArenaChallengeNum:int;
      
      public var arenaChallengeFindNum:int;
      
      public var specialItemBuyNum:Array;
      
      public var giftList:Array = [];
      
      public var oldLeaguePost:String = "";
      
      public var isPassword:int = 1;
      
      public var rechargeOrder:int;
      
      public var userGiftList:Array = [];
      
      public var enterNum:int;
      
      public var resetFeatherNum:int;
      
      public var collectPower:int = 0;
      
      public var weekBuyGoodsNum:Array;
      
      public var everyDaySetting:Object;
      
      public function PlayerInfoVO()
      {
         super();
      }
      
      public function get freeResurrectCnt() : int
      {
         return everyDaySetting["freeResurrectCnt"];
      }
      
      public function get p2() : UserVO
      {
         return _p2;
      }
      
      public function setP2(param1:UserVO) : void
      {
         param1.isMe = true;
         param1.Id = 1;
         _p2 = param1;
      }
      
      public function get p1() : UserVO
      {
         return _p1;
      }
      
      public function setP1(param1:UserVO) : void
      {
         param1.isMe = true;
         param1.Id = 0;
         _p1 = param1;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:RecordVO = null;
         var _loc3_:int = 0;
         super.buildFromObject(param1);
         this.records = new Vector.<RecordVO>();
         _loc3_ = 0;
         while(_loc3_ < param1.records.length)
         {
            _loc2_ = new RecordVO();
            _loc2_.buildFromObject(param1.records[_loc3_]);
            _loc2_.rid = _loc3_;
            this.records.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function getCurrentHorse(param1:int) : *
      {
         var _loc3_:* = undefined;
         var _loc2_:int = 0;
         if(!horseListVo)
         {
            return null;
         }
         _loc2_ = 0;
         while(_loc2_ < horseListVo.horseInfoVos.length)
         {
            _loc3_ = horseListVo.horseInfoVos[_loc2_];
            if(_loc3_.horseItemVo.status == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getCurrentPet(param1:int) : *
      {
         var _loc3_:* = undefined;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < petListVo.petInfoVos.length)
         {
            _loc3_ = petListVo.petInfoVos[_loc2_];
            if(_loc3_.petItemVo.status == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function get currentUserVo() : UserVO
      {
         if(pNum == 1)
         {
            return p1;
         }
         return p2;
      }
      
      public function getUserVoBypNum(param1:int) : UserVO
      {
         if(param1 == 1)
         {
            return p1;
         }
         return p2;
      }
      
      public function reinitHp() : void
      {
         p1.hp = p1.hpMax;
         p1.mp = p1.mpMax;
         if(p2)
         {
            p2.hp = p2.hpMax;
            p2.mp = p2.mpMax;
         }
      }
      
      public function hasEquips(param1:Array) : Boolean
      {
         var _loc2_:int = int(param1.length);
         return false;
      }
      
      public function UpdateEveryDaySetting(param1:Object) : void
      {
         if(param1.hasOwnProperty("everyDaySetting"))
         {
            this.everyDaySetting = param1.everyDaySetting;
         }
      }
      
      public function addArenaCoin(param1:int) : void
      {
         this.arenaMoney += param1;
      }
      
      public function addPetArenaCoin(param1:int) : void
      {
         this.petArenaMoney += param1;
      }
      
      public function get achieveReward() : Object
      {
         return achievement ? achievement.reward || {} : {};
      }
   }
}

