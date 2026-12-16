package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.NpcConfigVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.ChapterRoleProxy;
   import com.wdcgame.engine.model.proxy.MonsterProxy;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.model.proxy.NpcProxy;
   import com.wdcgame.engine.model.proxy.PvpNameProxy;
   import com.wdcgame.engine.model.proxy.RoleProxy;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.PetModelManamger;
   
   public class ManModelManager extends Singleton
   {
      
      private var _mansDict:Dictionary;
      
      private var _pets:Array;
      
      public var loseHp:int = 0;
      
      private var _npcVec:Vector.<NpcConfigVO>;
      
      private var _items:Dictionary = new Dictionary();
      
      private var _manIds:Array;
      
      public function ManModelManager()
      {
         super();
         _mansDict = new Dictionary();
         _manIds = [];
      }
      
      public static function getIns() : ManModelManager
      {
         return Singleton.getIns(ManModelManager);
      }
      
      public function addManConfig(param1:ManConfigVO, param2:String) : void
      {
         _mansDict[param1.id] = param1;
         _manIds.push(param1.id);
      }
      
      public function getAllManCharId() : Array
      {
         return _manIds;
      }
      
      public function getAllManResourceIds() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_:ManConfigVO in _mansDict)
         {
            if(_loc1_.indexOf(_loc2_.resourceId) == -1)
            {
               _loc1_.push(_loc2_.resourceId);
            }
         }
         return _loc1_;
      }
      
      public function getAllAssetsURLsByManID(param1:int) : Vector.<AssetVO>
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<AssetVO> = new Vector.<AssetVO>();
         _loc3_ = 0;
         while(_loc3_ < _mansDict.length)
         {
            if(_mansDict[_loc3_].id == param1)
            {
               return _loc2_.concat(_mansDict[_loc3_].resources);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getManById(param1:int, param2:Boolean = false, param3:Object = null) : RoleConfigVO
      {
         var _loc5_:RoleConfigVO = null;
         var _loc4_:RoleConfigVO = null;
         if(param2 == false)
         {
            _loc5_ = _mansDict[param1];
         }
         if(!_loc5_)
         {
            _loc4_ = RoleProxy.getConfigById(param1);
            if(!_loc4_)
            {
               _loc4_ = MonsterProxy.getConfigById(param1);
            }
            if(!_loc4_)
            {
               _loc4_ = PetModelManamger.getIns().getPetById(param1,param2,param3);
            }
            if(!_loc4_)
            {
               _loc4_ = MonsterRoleProxy.getConfigById(param1);
            }
            if(!_loc4_)
            {
               _loc4_ = ChapterRoleProxy.getConfigById(param1);
            }
            if(_loc4_)
            {
               if(param2 == false)
               {
                  _mansDict[param1] = _loc4_;
               }
               return _loc4_;
            }
            if(param1 != 111)
            {
               throw new Error("找不到人物=" + param1);
            }
         }
         return _loc5_;
      }
      
      public function getNPCById(param1:int) : RoleConfigVO
      {
         var _loc3_:RoleConfigVO = null;
         var _loc2_:RoleConfigVO = null;
         _loc3_ = _mansDict[param1];
         if(!_loc3_)
         {
            _loc2_ = NpcProxy.getConfigById(param1);
            if(_loc2_)
            {
               _mansDict[param1] = _loc2_;
            }
         }
         return _mansDict[param1];
      }
      
      public function getManByType(param1:int) : Vector.<RoleConfigVO>
      {
         var _loc2_:Vector.<RoleConfigVO> = new Vector.<RoleConfigVO>();
         for each(var _loc3_:RoleConfigVO in _mansDict)
         {
            if(_loc3_.manType == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getRandomPvpName() : String
      {
         var _loc1_:int = Math.random() * 59 + 1;
         return PvpNameProxy.getConfigById(_loc1_).name;
      }
      
      public function getRoleJsonById(param1:int) : Object
      {
         return RoleProxy.getJsonById(param1);
      }
      
      public function checkTakeOtherMan(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = this.getManById(param1[_loc5_]);
            _loc2_ = _loc3_.getTakeOtherMids();
            if(_loc2_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  param1.push(_loc2_[_loc4_]);
                  _loc4_++;
               }
            }
            _loc5_++;
         }
         return param1;
      }
   }
}

