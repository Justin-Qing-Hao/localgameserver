package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class PersonalShowManager extends Singleton
   {
      
      private var data:Object = {};
      
      private var dataRid:Object = {};
      
      private var timeName:String = "PersonalShowManager";
      
      private var timeCount:int = 700;
      
      private var timeNameOne:String = "PSMOne";
      
      private var timeCountOne:int = 6;
      
      private var timeCountOneValue:int = 0;
      
      public var personShowCount:int = 11;
      
      public function PersonalShowManager()
      {
         super();
      }
      
      public static function getIns() : PersonalShowManager
      {
         return Singleton.getIns(PersonalShowManager);
      }
      
      public function push(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:ITime = null;
         if(param1.hasOwnProperty("user"))
         {
            _loc5_ = String(param1.user.entityId).split("_c")[0];
            _loc2_ = Number(param1.user.uid);
            _loc4_ = Number(String(param1.user.entityId).split("_c")[1] || 0);
            data[_loc2_ + "-" + _loc4_] = param1.user;
            dataRid[_loc5_ + "-" + _loc4_] = param1.user;
            Unify.criticism(param1.user);
         }
         if(TimeFactory.getIns().getContentTime(timeName) == null)
         {
            _loc3_ = TimeFactory.getIns().createTime(timeName);
            _loc3_.setTimeStart(timeCount);
            _loc3_.setBackFunction(onTimeComplete);
         }
         this.getRemainTime();
      }
      
      public function getUser(param1:Number, param2:String = "", param3:int = 0) : Object
      {
         if(Unify.uidIsMySelf(param1))
         {
            return myData();
         }
         if(param2 != "")
         {
            return dataRid[param2 + "-" + param3] || dataRid[param2 + "-" + 1];
         }
         return data[param1 + "-" + param3] || dataRid[param1 + "-" + 1];
      }
      
      private function onTimeComplete(param1:Object) : void
      {
         if(param1.value == 0)
         {
         }
      }
      
      public function getRemainTime() : int
      {
         var time:ITime;
         if(TimeFactory.getIns().getContentTime(timeNameOne) == null)
         {
            time = TimeFactory.getIns().createTime(timeNameOne);
            time.setTimeStart(timeCountOne);
            time.setBackFunction((function():*
            {
               var onCom:Function;
               return onCom = function(param1:Object):void
               {
                  timeCountOneValue = param1.value;
               };
            })());
         }
         return timeCountOneValue;
      }
      
      private function myData() : Object
      {
         return {"uid":GameData.uid};
      }
      
      public function getCriticis(param1:Number, param2:String) : Number
      {
         if(Unify.uidIsMySelf(param1))
         {
            return RecordUserManager.getIns().criticism[param2];
         }
         var _loc3_:Object = data[param1 + "-0"] || data[param1 + "-1"];
         return _loc3_.criticism[param2] || 0;
      }
      
      public function setCriticis(param1:Number, param2:String, param3:Number) : void
      {
         var _loc4_:Object = data[param1 + "-0"] || data[param1 + "-1"];
         _loc4_.criticism[param2] += param3;
      }
      
      public function requestData(param1:Number, param2:Function) : void
      {
         var proxy:RequestProxy;
         var getData:*;
         var uid:Number = param1;
         var callBack:Function = param2;
         var data:Object = getUser(uid);
         if(data != null)
         {
            callBack({"user":data});
         }
         else
         {
            getData = function(param1:Object):void
            {
               callBack(param1);
               push(param1);
            };
            proxy = new RequestProxy();
            proxy.sendMessage("connector.roleHandler.getOfflineUserInfo",getData,{"uid":uid});
         }
      }
   }
}

