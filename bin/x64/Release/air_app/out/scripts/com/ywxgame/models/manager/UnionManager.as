package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.union.MyUnionVo;
   import com.ywxgame.models.vo.union.UnionListVo;
   import com.ywxgame.models.vo.union.UnionLogVo;
   import com.ywxgame.models.vo.union.UnionMemberVo;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import models.GameData;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionFunctionVo;
   import models.vo.module.UnionWarehouseVo;
   import modules.utils.Unify;
   
   public class UnionManager extends Singleton
   {
      
      private var unionList:Object = {};
      
      private var unionListVitality:Array;
      
      private var unionListRecommend:Array;
      
      private var unionTotal:int = 0;
      
      private var unionTotalVitality:int = 0;
      
      private var unionTotalRecommend:int = 0;
      
      private var unionMember:Object = {};
      
      private var myUnion:MyUnionVo;
      
      private var leagueId:String = "";
      
      private var applyList:Array = [];
      
      private var logList:Array = [];
      
      private var messageList:Array = [];
      
      private var logWhList:Array = [];
      
      private var warehouse:Object = {};
      
      private var _unionMoney:int = 0;
      
      private var _unionLevel:int = 0;
      
      private var _leagueDevote:Object;
      
      private var _camp:int = 0;
      
      private var _warehouseVo:UnionWarehouseVo;
      
      private var _leagueWar:Object;
      
      public var unionData:Object = {};
      
      public var showUid:Boolean;
      
      public var bossCopyStatus:int;
      
      public var unionWarVo:UnionWarVo;
      
      public function UnionManager()
      {
         super();
      }
      
      public static function getIns() : UnionManager
      {
         return Singleton.getIns(UnionManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         applyList.length = 0;
         if(param1.hasOwnProperty("league"))
         {
            _loc2_ = param1.league;
            leagueId = _loc2_.leagueId;
            unionMoney = _loc2_.unionMoney;
            leagueDevote = _loc2_.leagueDevote;
            _unionLevel = _loc2_.leagueLevel;
            _camp = _loc2_.camp;
            bossCopyStatus = _loc2_.bossCopyStatus;
            if(_loc2_.hasOwnProperty("leagueName"))
            {
               unionData["id"] = leagueId;
               unionData["name"] = _loc2_.leagueName;
               unionData["job"] = int(_loc2_.leagueJob);
            }
         }
         if(param1.leagueWar)
         {
            _leagueWar = param1.leagueWar;
         }
      }
      
      public function initMyUnion(param1:Object) : void
      {
         var _loc2_:Object = null;
         if(param1.hasOwnProperty("league"))
         {
            _loc2_ = param1.league;
            myUnion = new MyUnionVo();
            myUnion.buildFromObject(_loc2_);
            myUnion.buildFromObject(_loc2_.applyForSetting);
            if(_loc2_.leagueWarSetting)
            {
               unionWarVo = new UnionWarVo();
               unionWarVo.buildFromObject(_loc2_.leagueWarSetting);
               unionWarVo.leagueWarApplyNum = _loc2_.leagueWarApplyNum;
            }
            if(_loc2_.hasOwnProperty("serverTime"))
            {
               GameData.serverTime = _loc2_.serverTime;
            }
         }
      }
      
      public function unionExit() : void
      {
         leagueId = "";
         unionList = {};
         applyList = [];
         logList = [];
         logWhList = [];
         myUnion = null;
      }
      
      public function get myUnionInfo() : MyUnionVo
      {
         return myUnion;
      }
      
      public function get myJob() : int
      {
         return myUnion.job;
      }
      
      public function getMyJobName(param1:int = -1) : *
      {
         var _loc2_:Array = ["盟主","副盟主","护法","精英","成员"];
         if(param1 == -1)
         {
            return _loc2_;
         }
         return _loc2_[param1];
      }
      
      public function get jobFmzUp() : Boolean
      {
         return myJob <= 1;
      }
      
      public function get jobHfUp() : Boolean
      {
         return myJob <= 3;
      }
      
      public function getMyBuyNumber(param1:int = -1) : int
      {
         if(param1 == -1)
         {
            param1 = myJob;
         }
         var _loc2_:int = 20;
         if(myUnion.jobSetting.buyItemLimit)
         {
            _loc2_ = int(myUnion.jobSetting.buyItemLimit[param1]);
         }
         return _loc2_;
      }
      
      public function get hasUnion() : Boolean
      {
         return myUnionId != "";
      }
      
      public function get camp() : int
      {
         return _camp;
      }
      
      public function get myUnionId() : String
      {
         leagueId = leagueId == null ? "" : leagueId;
         return leagueId;
      }
      
      public function pushUnionList(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:UnionListVo = null;
         var _loc4_:Object = null;
         var _loc2_:int = int(param1.page);
         unionTotal = param1.total;
         var _loc7_:Array = param1.rows;
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = new UnionListVo();
            _loc4_ = _loc7_[_loc6_];
            _loc5_.buildFromObject(_loc4_);
            _loc5_.buildFromObject(_loc4_.applyForSetting);
            _loc3_.push(_loc5_);
            _loc6_++;
         }
         unionList[_loc2_] = _loc3_;
      }
      
      public function pushUnionListVitality(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:UnionListVo = null;
         var _loc3_:Object = null;
         var _loc2_:Array = param1.rank;
         unionTotalVitality = _loc2_.length;
         unionListVitality = [];
         _loc5_ = 0;
         while(_loc5_ < unionTotalVitality)
         {
            _loc4_ = new UnionListVo();
            _loc3_ = _loc2_[_loc5_];
            _loc4_.buildFromObject(_loc3_);
            _loc4_.buildFromObject(_loc3_.applyForSetting);
            _loc4_.rank = _loc5_ + 1;
            unionListVitality.push(_loc4_);
            _loc5_++;
         }
      }
      
      public function pushUnionListRecommend(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:UnionListVo = null;
         var _loc3_:Object = null;
         var _loc2_:Array = param1.rows;
         unionTotalRecommend = _loc2_.length;
         unionListRecommend = [];
         _loc5_ = 0;
         while(_loc5_ < unionTotalRecommend)
         {
            _loc4_ = new UnionListVo();
            _loc3_ = _loc2_[_loc5_];
            _loc4_.buildFromObject(_loc3_);
            _loc4_.buildFromObject(_loc3_.applyForSetting);
            _loc4_.rank = _loc5_ + 1;
            unionListRecommend.push(_loc4_);
            _loc5_++;
         }
      }
      
      public function hasUnionListByPage(param1:int) : Boolean
      {
         return unionList[param1] != null ? true : false;
      }
      
      public function getUnionListByPage(param1:int) : Array
      {
         return unionList[param1] || [];
      }
      
      public function get unionListTotal() : int
      {
         return unionTotal;
      }
      
      public function getUnionListVitality() : Array
      {
         return unionListVitality || [];
      }
      
      public function getUnionListRecommend() : Array
      {
         return unionListRecommend || [];
      }
      
      public function get unionListTotalVitality() : int
      {
         return unionTotalVitality;
      }
      
      public function get unionListTotalRecommend() : int
      {
         return unionTotalRecommend;
      }
      
      public function removeUnionList() : void
      {
         unionList = {};
      }
      
      public function setApplyList(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionMemberVo = null;
         var _loc4_:Array = param1.data;
         applyList.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = new UnionMemberVo();
            _loc2_.buildFromObject(_loc4_[_loc3_]);
            applyList.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function getApplyList() : Array
      {
         return applyList;
      }
      
      public function setLogList(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionLogVo = null;
         var _loc4_:Array = param1.content;
         logList.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = new UnionLogVo();
            _loc2_.buildFromString(_loc4_[_loc3_]);
            logList.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function getLogList() : Array
      {
         return logList;
      }
      
      public function setWhLogList(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = param1.content || [];
         logWhList.length = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            logWhList.push(_loc3_[_loc2_]);
            _loc2_++;
         }
      }
      
      public function getWhLogList() : Array
      {
         return logWhList;
      }
      
      public function pushMessage(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Array = param1 as Array;
         var _loc2_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc2_ += _loc5_[_loc4_] + " ";
            _loc4_++;
         }
         var _loc3_:UnionLogVo = new UnionLogVo();
         _loc3_.buildFromString(_loc2_);
         messageList.unshift(_loc3_);
      }
      
      public function setMessageList(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionLogVo = null;
         var _loc4_:Array = param1.content;
         messageList.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = new UnionLogVo();
            _loc2_.buildFromString(_loc4_[_loc3_]);
            messageList.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function updateMessage(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionLogVo = null;
         _loc3_ = 0;
         while(_loc3_ < messageList.length)
         {
            _loc2_ = messageList[_loc3_];
            if(_loc2_.original == param1)
            {
               _loc2_.original = null;
               messageList.splice(_loc3_,1);
            }
            _loc3_++;
         }
      }
      
      public function getMessageList() : Array
      {
         return messageList;
      }
      
      public function get unionMemberIsMax() : Boolean
      {
         return myUnion.userNum == myUnion.numMax;
      }
      
      public function removeAll() : void
      {
         removeUnionList();
      }
      
      public function updateDevote(param1:Object) : void
      {
         initData({"league":param1.self});
         initMyUnion(param1);
      }
      
      public function get unionMoney() : int
      {
         return _unionMoney;
      }
      
      public function get unionLevel() : int
      {
         return _unionLevel;
      }
      
      public function set unionMoney(param1:int) : void
      {
         _unionMoney = param1;
      }
      
      public function updateUnionMoney(param1:int) : void
      {
         _unionMoney += param1;
      }
      
      public function get leagueDevote() : Object
      {
         return _leagueDevote;
      }
      
      public function set leagueDevote(param1:Object) : void
      {
         _leagueDevote = param1;
      }
      
      public function removeApplyByUid(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionMemberVo = null;
         _loc3_ = 0;
         while(_loc3_ < applyList.length)
         {
            _loc2_ = applyList[_loc3_];
            if(_loc2_.uid == param1)
            {
               applyList.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
      
      public function seek(param1:String, param2:int = 0) : Array
      {
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:String = null;
         var _loc4_:RegExp = null;
         var _loc5_:Array = null;
         var _loc7_:Array = [];
         if(param2 == 0)
         {
            _loc3_ = myUnion.unionMemberVos;
         }
         else
         {
            _loc3_ = applyList;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc8_].name;
            _loc4_ = new RegExp(param1,"g");
            _loc5_ = _loc6_.match(_loc4_);
            if(_loc5_.length > 0)
            {
               _loc7_.push(_loc3_[_loc8_]);
            }
            _loc8_++;
         }
         return _loc7_;
      }
      
      public function openFunctionById(param1:int) : Boolean
      {
         var _loc2_:UnionFunctionVo = ItemVoManager.getIns().getConfigVoById(param1,"UnionFunction") as UnionFunctionVo;
         return unionLevel >= _loc2_.unionLevel;
      }
      
      public function get uids() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:Number = NaN;
         var _loc3_:Array = [];
         var _loc2_:Array = myUnion.unionMemberVos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = Number(_loc2_[_loc4_].uid);
            if(_loc1_ != GameData.uid)
            {
               _loc3_.push(_loc1_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function get warehouseHelp() : UnionWarehouseVo
      {
         if(_warehouseVo == null)
         {
            _warehouseVo = Unify.vo(101045001,"UnionWarehouse");
         }
         return _warehouseVo;
      }
      
      public function setWarehouse(param1:*) : void
      {
         warehouse = param1.warehouse;
      }
      
      public function getWarehouse() : Object
      {
         return warehouse;
      }
      
      public function get vipNum() : String
      {
         var _loc1_:int = VipModelManager.getIns().vipVo.unionRoleDevote;
         return _loc1_ > 0 ? "（+" + _loc1_ + "）" : "";
      }
      
      public function removeCount(param1:String, param2:int) : void
      {
         if(_leagueWar[param1])
         {
            _leagueWar[param1] = param2;
         }
      }
      
      public function get unionWarRed() : Boolean
      {
         if(_leagueWar)
         {
            if(_leagueWar.atk > 0)
            {
               return true;
            }
            if(_leagueWar.export > 0)
            {
               return true;
            }
         }
         return false;
      }
   }
}

