package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.vo.module.CheerHelperVo;
   import modules.utils.Unify;
   
   public class CheerGmManager extends Singleton
   {
      
      private var npcWorld:Object = {};
      
      private var npcPerson:Object = {};
      
      private var cheerHelperVo:CheerHelperVo;
      
      private var _currNpc:int;
      
      public function CheerGmManager()
      {
         super();
      }
      
      public static function getIns() : CheerGmManager
      {
         return Singleton.getIns(CheerGmManager);
      }
      
      public function get currNpc() : int
      {
         return _currNpc;
      }
      
      public function set currNpc(param1:int) : void
      {
         _currNpc = param1;
      }
      
      public function initWorld(param1:Object) : void
      {
         if(param1.hasOwnProperty("npc"))
         {
            npcWorld = param1.npc;
         }
      }
      
      public function initPerson(param1:Object) : void
      {
         if(param1.hasOwnProperty("cheer"))
         {
            npcPerson = param1.cheer;
         }
         cheerHelperVo = Unify.vo(1,"CheerHelper") as CheerHelperVo;
      }
      
      public function get helperVo() : CheerHelperVo
      {
         return cheerHelperVo;
      }
      
      public function get currLikings() : Array
      {
         var _loc2_:Array = helperVo.liking.split(";");
         return String(_loc2_[currNpc]).split(",");
      }
      
      public function get npcName() : String
      {
         var _loc2_:Array = helperVo.name.split(";");
         return String(_loc2_[currNpc]);
      }
      
      public function getCurrRewardVos() : Array
      {
         var _loc2_:Array = helperVo.rewardIdLiking.split(";");
         return String(_loc2_[currNpc]).split(",");
      }
      
      public function get currWorld() : Number
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Number = 0;
         var _loc3_:String = "npc_" + currNpc;
         if(npcWorld.hasOwnProperty(_loc3_))
         {
            _loc4_ = int(npcWorld[_loc3_]);
            _loc2_ = 0;
            for each(var _loc1_:int in npcWorld)
            {
               _loc2_ += _loc1_;
            }
            _loc5_ = _loc4_ / _loc2_;
         }
         return _loc5_;
      }
      
      public function get currPerson() : Number
      {
         var _loc3_:Object = null;
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:Number = 0;
         if(npcPerson.hasOwnProperty(currNpc))
         {
            _loc3_ = npcPerson[currNpc];
            _loc1_ = currLikings;
            _loc2_ = int(_loc1_[1]);
            _loc4_ = _loc3_.val / _loc2_;
         }
         return _loc4_;
      }
      
      public function get currWorldValue() : Number
      {
         var _loc2_:Number = 0;
         var _loc1_:String = "npc_" + currNpc;
         if(npcWorld.hasOwnProperty(_loc1_))
         {
            _loc2_ = Number(npcWorld[_loc1_]);
         }
         return _loc2_;
      }
      
      public function get currPersonValue() : Number
      {
         var _loc1_:Number = 0;
         if(npcPerson.hasOwnProperty(currNpc))
         {
            _loc1_ = Number(npcPerson[currNpc].val);
         }
         return _loc1_;
      }
      
      public function hasCurrReward(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:Object = null;
         if(npcPerson.hasOwnProperty(currNpc))
         {
            _loc2_ = npcPerson[currNpc];
            if(_loc2_.hasOwnProperty("reward"))
            {
               _loc3_ = Boolean(_loc2_.reward[param1]);
            }
         }
         return _loc3_;
      }
   }
}

