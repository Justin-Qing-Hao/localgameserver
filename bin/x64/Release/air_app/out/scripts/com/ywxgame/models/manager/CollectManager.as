package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.CollectServerVo;
   import models.vo.module.CollectPhotoVo;
   import modules.utils.Unify;
   
   public class CollectManager extends Singleton
   {
      
      private var data:Object;
      
      private var petAlbum:Object = {};
      
      private var collectPhotoVos:Array;
      
      private var collectPhotoRewardVos:Array;
      
      public function CollectManager()
      {
         super();
      }
      
      public static function getIns() : CollectManager
      {
         return Singleton.getIns(CollectManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("collectData"))
         {
            data = param1.collectData;
         }
         if(param1.hasOwnProperty("petAlbum"))
         {
            petAlbum = param1.petAlbum;
         }
         if(collectPhotoVos == null)
         {
            collectPhotoVos = Unify.vos("CollectPhoto");
            Unify.arraySortByParam(collectPhotoVos,"id");
         }
         if(collectPhotoRewardVos == null)
         {
            collectPhotoRewardVos = Unify.vos("CollectPhotoReward");
            Unify.arraySortByParam(collectPhotoRewardVos,"id");
         }
      }
      
      public function get collectData() : Object
      {
         return data;
      }
      
      public function checkPet(param1:String) : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:CollectServerVo = null;
         if(data)
         {
            for(var _loc4_:String in data)
            {
               _loc2_ = data[_loc4_];
               if(_loc2_)
               {
                  _loc3_ = new CollectServerVo();
                  _loc3_.buildFromObject(_loc2_);
                  if(_loc3_.petEntityId == param1)
                  {
                     if(_loc3_.reward == 0)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      public function getPhotoVosByTabel(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:CollectPhotoVo = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < collectPhotoVos.length)
         {
            _loc3_ = collectPhotoVos[_loc4_];
            if(param1 == _loc3_.table)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getPhotoVosByType(param1:int, param2:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:CollectPhotoVo = null;
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            if(param1 == _loc4_.type)
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function getPhotoPreload(param1:int, param2:Array, param3:Boolean = false) : String
      {
         var _loc7_:int = 0;
         var _loc6_:CollectPhotoVo = null;
         var _loc4_:int = int(param2.length);
         var _loc5_:int = 0;
         if(param3)
         {
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc6_ = param2[_loc7_];
               if(getPhotoData(_loc6_.id))
               {
                  _loc5_++;
               }
               _loc7_++;
            }
         }
         else
         {
            _loc4_ = 0;
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc6_ = param2[_loc7_];
               if(param1 == _loc6_.type)
               {
                  _loc4_++;
                  if(getPhotoData(_loc6_.id))
                  {
                     _loc5_++;
                  }
               }
               _loc7_++;
            }
         }
         return _loc5_ + "/" + _loc4_;
      }
      
      public function getShowRewardTip(param1:int) : String
      {
         var _loc2_:CollectPhotoVo = Unify.vo(param1,"CollectPhoto") as CollectPhotoVo;
         return _loc2_ ? Unify.tip(779,_loc2_.name) : "";
      }
      
      public function getPhotoData(param1:int) : Object
      {
         return petAlbum[param1];
      }
      
      public function get photoData() : Object
      {
         return petAlbum;
      }
      
      public function hasPhotoReward(param1:int) : Boolean
      {
         if(petAlbum.reward)
         {
            return petAlbum.reward[param1];
         }
         return false;
      }
   }
}

