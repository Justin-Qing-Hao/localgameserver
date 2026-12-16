package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import localsignin.MonthBridge;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SigninMonthHelperVo;
   import models.vo.module.SigninMonthTotalVo;
   import models.vo.module.SigninMonthVo;
   import modules.utils.Unify;
   
   public class SigninMonthManager extends Singleton
   {
      
      private var data:Object;
      
      private var siginHelpIds:Array;
      
      private var signinId:Number;
      
      private var currDayId:String;
      
      private var signinMonthVos:Array;
      
      public function SigninMonthManager()
      {
         super();
      }
      
      public static function getIns() : SigninMonthManager
      {
         return Singleton.getIns(SigninMonthManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("signinMonth"))
         {
            data = param1.signinMonth;
         }
         if(!signinMonthVos)
         {
            signinMonthVos = Unify.vos("SigninMonth");
         }
         this.initDate();
      }
      
      public function initDate() : void
      {
         this.data = MonthBridge.prepare(this.data);
         this.siginHelpIds = null;
         this.signinMonthVos = Unify.vos("SigninMonth");
         this.currDayId = MonthBridge.today();
         signinId = helpIds[tabbarIndex];
      }
      
      public function setResigninData(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("signinMonth"))
         {
            data = param1.signinMonth;
         }
      }
      
      public function get tabbarIndex() : int
      {
         var _loc1_:int = helpIds.indexOf(currDayId.substr(0,6));
         return _loc1_ < 0 ? 0 : _loc1_;
      }
      
      public function get helpIds() : Array
      {
         if(!siginHelpIds)
         {
            siginHelpIds = CommonConfig.signinMonthHelpId.split(";");
         }
         return siginHelpIds;
      }
      
      public function setSigninId(param1:*) : void
      {
         signinId = helpIds[param1];
      }
      
      public function getSigninId() : Number
      {
         return signinId;
      }
      
      public function get helpVo() : SigninMonthHelperVo
      {
         return Unify.vo(signinId,"SigninMonthHelper");
      }
      
      public function get signinNames() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < helpIds.length)
         {
            _loc1_.push(Unify.vo(helpIds[_loc2_],"SigninMonthHelper").name);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get currentDayId() : String
      {
         return currDayId;
      }
      
      public function isSigninByDay(param1:Object) : Boolean
      {
         return data[signinId].days[param1];
      }
      
      public function isCanReward(param1:String, param2:int) : Boolean
      {
         if(param2 <= signinTotal)
         {
            return !data[signinId].totalReward[param1];
         }
         return false;
      }
      
      public function isGetReward(param1:String) : Boolean
      {
         return data[signinId].totalReward[param1];
      }
      
      public function get signinTotal() : int
      {
         return Unify.objLength(data[signinId].days);
      }
      
      public function get isExalt() : Boolean
      {
         return !!data[signinId].zhizun;
      }
      
      public function get allExaltItem() : Array
      {
         var id:String;
         var tvo:SigninMonthTotalVo;
         var itemIds:Array;
         var numIds:Array;
         var j:int;
         var itemId:String;
         var itemNum:Number;
         var len:int;
         var vo:SigninMonthVo;
         var k:String;
         var array:Array = [];
         var totalDayNums:Array = helpVo.totalDayNum.split(";");
         var data:Object = {};
         var i:int = totalDayNums.length - 1;
         while(i >= 0)
         {
            id = signinId + "_" + totalDayNums[i];
            tvo = Unify.vo(id,"SigninMonthTotal");
            itemIds = tvo.subType_zhizun.split(",");
            numIds = tvo.count_zhizun.split(",");
            j = 0;
            while(j < itemIds.length)
            {
               itemId = itemIds[j];
               itemNum = Number(numIds[j]);
               if(!data[itemId])
               {
                  data[itemId] = 0;
               }
               var _loc2_:* = itemId;
               var _loc3_:* = data[_loc2_] + itemNum;
               data[_loc2_] = _loc3_;
               j = j + 1;
            }
            i = i - 1;
         }
         len = int(signinMonthVos.length);
         i = 0;
         while(i < len)
         {
            vo = signinMonthVos[i];
            if(vo.signinMonth == signinId)
            {
               itemId = String(vo.subType_zhizun);
               itemNum = vo.count_zhizun;
               if(!data[itemId])
               {
                  data[itemId] = 0;
               }
               _loc3_ = itemId;
               _loc2_ = data[_loc3_] + itemNum;
               data[_loc3_] = _loc2_;
            }
            i = i + 1;
         }
         for(k in data)
         {
            array.push({
               "id":k,
               "num":data[k]
            });
         }
         array.sort(function(param1:*, param2:*):int
         {
            var _loc4_:int = ItemVoManager.getIns().getPropQuality(param2.id);
            var _loc3_:int = ItemVoManager.getIns().getPropQuality(param1.id);
            if(_loc4_ == _loc3_)
            {
               return param2.id - param1.id;
            }
            return _loc4_ - _loc3_;
         });
         return array;
      }
      
      public function get rewardExaltItem() : Array
      {
         var k:String;
         var id:String;
         var tvo:SigninMonthTotalVo;
         var itemIds:Array;
         var numIds:Array;
         var j:int;
         var itemId:String;
         var itemNum:Number;
         var vo:SigninMonthVo;
         var array:Array = [];
         var rewardDa:Object = this.data[signinId].totalReward;
         var data:Object = {};
         for(k in rewardDa)
         {
            id = k;
            tvo = Unify.vo(id,"SigninMonthTotal");
            itemIds = tvo.subType_zhizun.split(",");
            numIds = tvo.count_zhizun.split(",");
            j = 0;
            while(j < itemIds.length)
            {
               itemId = itemIds[j];
               itemNum = Number(numIds[j]);
               if(!data[itemId])
               {
                  data[itemId] = 0;
               }
               var _loc2_:* = itemId;
               var _loc3_:* = data[_loc2_] + itemNum;
               data[_loc2_] = _loc3_;
               j = j + 1;
            }
         }
         rewardDa = this.data[signinId].days;
         for(k in rewardDa)
         {
            id = k;
            vo = Unify.vo(id,"SigninMonth");
            itemId = String(vo.subType_zhizun);
            itemNum = vo.count_zhizun;
            if(!data[itemId])
            {
               data[itemId] = 0;
            }
            _loc3_ = itemId;
            _loc2_ = data[_loc3_] + itemNum;
            data[_loc3_] = _loc2_;
         }
         for(k in data)
         {
            array.push({
               "id":k,
               "num":data[k]
            });
         }
         array.sort(function(param1:*, param2:*):int
         {
            return ItemVoManager.getIns().getPropQuality(param2.id) - ItemVoManager.getIns().getPropQuality(param1.id);
         });
         return array;
      }
      
      public function get canGetReward() : Boolean
      {
         return MonthBridge.canGetReward(this.data);
      }
   }
}

