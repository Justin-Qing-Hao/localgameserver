package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.GameData;
   import models.vo.module.StoveHelperVo;
   import models.vo.module.StoveVo;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   
   public class DanFangManager extends Singleton
   {
      
      private var _fire:Number = 0;
      
      private var _level:Number = 0;
      
      private var _openStove:Object;
      
      private var _openTime:Number = 0;
      
      private var _activeId:int = 0;
      
      private var _helpVo:StoveHelperVo;
      
      private var _vos:Array;
      
      private var _rankDatas:Array;
      
      public function DanFangManager()
      {
         super();
      }
      
      public static function getIns() : DanFangManager
      {
         return Singleton.getIns(DanFangManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1)
         {
            _fire = param1.fire;
            _level = param1.level;
            _openStove = param1.openStove;
            _openTime = param1.openTime;
            _activeId = param1.id;
            if(!helpVo)
            {
               helpVo = Unify.vo(1,"StoveHelper");
            }
         }
      }
      
      public function get fire() : Number
      {
         return _fire;
      }
      
      public function set fire(param1:Number) : void
      {
         _fire = param1;
      }
      
      public function get level() : Number
      {
         return _level;
      }
      
      public function set level(param1:Number) : void
      {
         _level = param1;
      }
      
      public function get helpVo() : StoveHelperVo
      {
         return _helpVo;
      }
      
      public function set helpVo(param1:StoveHelperVo) : void
      {
         _helpVo = param1;
      }
      
      public function get openTime() : Number
      {
         if(GameData.serverTime > _openTime)
         {
            _openTime = 0;
         }
         return _openTime;
      }
      
      public function get openStove() : Object
      {
         return _openStove;
      }
      
      public function getCheckStoveById(param1:int) : Object
      {
         return _openStove[param1] || null;
      }
      
      public function get canUpgrade() : Boolean
      {
         var _loc6_:StoveVo = null;
         var _loc3_:Array = helpVo.stoveLevel.split(";");
         var _loc4_:int = int(_loc3_[_loc3_.length - 1]);
         var _loc5_:int = int(helpVo.danFangNum.split(";")[level - 1]);
         var _loc2_:int = 0;
         if(level < _loc4_)
         {
            for(var _loc1_:String in openStove)
            {
               _loc6_ = Unify.vo(_loc1_,"Stove");
               if(_loc6_.stoveLevel == level)
               {
                  _loc2_++;
               }
            }
            return _loc2_ == _loc5_;
         }
         return false;
      }
      
      public function setRankDatas(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc9_:StoveVo = null;
         var _loc6_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:Number = NaN;
         var _loc11_:String = null;
         var _loc7_:String = null;
         var _loc13_:Number = NaN;
         var _loc14_:String = null;
         var _loc2_:Number = NaN;
         var _loc4_:Object = null;
         var _loc3_:Object = null;
         if(TimeFactory.getIns().createAndStart("danFang",5))
         {
            return;
         }
         _rankDatas = [];
         var _loc16_:Array = Unify.vos("Stove");
         var _loc10_:Array = helpVo.fireName.split(";");
         _loc8_ = 0;
         while(_loc8_ < _loc16_.length)
         {
            _loc9_ = _loc16_[_loc8_];
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               _loc15_ = _loc9_.id;
               _loc5_ = _loc6_;
               _loc12_ = GameData.serverTime * 10;
               _loc11_ = _loc15_ + "_" + _loc5_;
               _loc7_ = _loc10_[_loc6_];
               _loc13_ = 0;
               _loc14_ = "";
               _loc2_ = 0;
               _loc4_ = param1[_loc11_];
               if(_loc4_)
               {
                  _loc4_ = JSON.parse(String(_loc4_));
                  _loc13_ = Number(_loc4_.time);
                  _loc14_ = _loc4_.name;
                  _loc2_ = Number(_loc4_.uid);
                  _loc12_ -= _loc13_;
               }
               _loc3_ = {
                  "id":_loc11_,
                  "danName":_loc9_.name,
                  "fire":_loc7_,
                  "uid":_loc2_,
                  "time":_loc13_,
                  "name":_loc14_,
                  "rankId":_loc15_,
                  "rankType":_loc5_,
                  "rankTime":_loc12_
               };
               _rankDatas.push(_loc3_);
               _loc6_++;
            }
            _loc8_++;
         }
         Unify.arraySortByParams(_rankDatas,["rankTime","rankId","rankType"]);
      }
      
      public function get rankDatas() : Array
      {
         return _rankDatas;
      }
      
      public function get checkReward() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:TaskDataVo = null;
         if(!_vos)
         {
            _vos = Unify.vos("StoveTask");
         }
         var _loc1_:int = int(_vos.length);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = TaskManager.getIns().getDanFangTaskData(_vos[_loc3_].id);
            if(_loc2_ && _loc2_.status == 2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}

