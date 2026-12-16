package modules.wishPool.model
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.WishServerVo;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WishCommonVo;
   import modules.utils.Unify;
   
   public class WishPoolProxy extends RequestProxy
   {
      
      public static const NAME:String = "WishPoolProxy";
      
      public static var commonVo:WishCommonVo;
      
      public static var curKey:String;
      
      public static var prevKey:String;
      
      private static var hasPrevReward:Boolean;
      
      public static var currWorld:Array = [];
      
      public static var currCamp:Array = [];
      
      public static var prevWorld:Array = [];
      
      public static var prevCamp:Array = [];
      
      private static var myReward:Array = [];
      
      public function WishPoolProxy(param1:String = null, param2:Object = null)
      {
         super("WishPoolProxy",param2);
      }
      
      public static function initData(param1:Object) : void
      {
         if(commonVo == null)
         {
            commonVo = ItemVoManager.getIns().getConfigVoById(1,"WishCommon") as WishCommonVo;
         }
         myReward.length = 0;
         curKey = param1.curKey;
         prevKey = param1.lastKey;
         setData(currWorld,currCamp,param1.cur);
         setData(prevWorld,prevCamp,param1.last);
      }
      
      public static function setData(param1:Array, param2:Array, param3:Object) : void
      {
         var _loc5_:WishServerVo = null;
         param1.length = param2.length = 0;
         for each(var _loc4_:Object in param3)
         {
            _loc5_ = new WishServerVo();
            _loc5_.buildFromObject(_loc4_);
            if(_loc5_.isWorld)
            {
               param1.push(_loc5_);
            }
            else if(_loc5_.isMyCamp)
            {
               param2.push(_loc5_);
            }
         }
         Unify.arraySortByParam(param1,"pos");
         Unify.arraySortByParam(param2,"pos");
      }
      
      public static function getMyWishCntByPos(param1:int) : int
      {
         var _loc3_:Object = EveryWeekSetting.getIns().wish[curKey];
         var _loc2_:int = 0;
         if(_loc3_)
         {
            _loc2_ = int(_loc3_["pos"][param1] || 0);
         }
         return _loc2_;
      }
      
      public static function get hasWishMax() : Boolean
      {
         var _loc1_:Object = EveryWeekSetting.getIns().wish[curKey];
         if(_loc1_ && _loc1_.pos)
         {
            return Unify.objLength(_loc1_.pos) == commonVo.wishMax;
         }
         return false;
      }
      
      public static function get wishCount() : int
      {
         var _loc1_:Object = EveryWeekSetting.getIns().wish[curKey];
         if(_loc1_ && _loc1_.pos)
         {
            return Unify.objLength(_loc1_.pos);
         }
         return 0;
      }
      
      public static function getIsMyWishPool(param1:int) : Boolean
      {
         var _loc2_:Object = EveryWeekSetting.getIns().wish[curKey];
         if(_loc2_ && _loc2_.pos)
         {
            return _loc2_.pos.hasOwnProperty(param1);
         }
         return false;
      }
      
      public static function get hasPrevRewardList() : Boolean
      {
         if(hasPrevReward == false)
         {
            for each(var _loc1_:Object in prevWorld)
            {
               _loc1_ = _loc1_.rewardUser;
               if(_loc1_ && Unify.objLength(_loc1_) > 0)
               {
                  hasPrevReward = true;
                  break;
               }
            }
         }
         return hasPrevReward;
      }
      
      public static function get hasMyPrevReward() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:Object = EveryWeekSetting.getIns().wish[prevKey];
         if(_loc2_)
         {
            _loc3_ = _loc2_.hasOwnProperty("pos") ? Unify.objLength(_loc2_.pos) : 0;
            _loc1_ = _loc2_.hasOwnProperty("reward");
            return _loc3_ > 0 && _loc1_ == false;
         }
         return false;
      }
      
      public static function get bestRewardList() : Array
      {
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:WishServerVo = null;
         var _loc4_:String = null;
         var _loc3_:String = null;
         var _loc7_:String = null;
         var _loc2_:String = null;
         var _loc1_:Array = [];
         if(hasPrevRewardList)
         {
            _loc6_ = [];
            if(prevWorld.length > 0)
            {
               _loc6_.push(prevWorld[prevWorld.length - 1]);
            }
            if(prevCamp.length > 0)
            {
               _loc6_.push(prevWorld[prevCamp.length - 1]);
            }
            _loc9_ = 0;
            while(_loc9_ < _loc6_.length)
            {
               _loc8_ = _loc6_[_loc9_];
               for each(var _loc5_:Object in _loc8_.rewardUser)
               {
                  _loc4_ = _loc8_.vo.name;
                  _loc3_ = _loc5_.name;
                  _loc7_ = ItemVoManager.getIns().getPropName(_loc8_.vo.reward_subType);
                  _loc2_ = ItemVoManager.getIns().getTipReplaces(541,[_loc3_,_loc4_,_loc7_]);
                  _loc1_.push(_loc2_);
               }
               _loc9_++;
            }
         }
         return Unify.getRandomArrayByArray(_loc1_);
      }
      
      public static function get myRewardLog() : Array
      {
         var _loc11_:Array = null;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc2_:String = null;
         var _loc13_:int = 0;
         var _loc3_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:WishServerVo = null;
         var _loc15_:Array = null;
         var _loc12_:String = null;
         var _loc10_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc6_:String = null;
         if(myReward.length == 0)
         {
            _loc11_ = [];
            _loc4_ = EveryWeekSetting.getIns().wish[prevKey];
            if(_loc4_ && _loc4_.pos)
            {
               _loc5_ = prevWorld.concat(prevCamp);
               _loc2_ = RecordUserManager.getIns().currentRecordVo._id;
               for(var _loc7_:int in _loc4_.pos)
               {
                  _loc13_ = -1;
                  _loc3_ = {};
                  _loc8_ = 0;
                  while(_loc8_ < _loc5_.length)
                  {
                     _loc9_ = _loc5_[_loc8_];
                     if(_loc9_.rewardUser && _loc9_.pos == _loc7_)
                     {
                        var _loc17_:int = 0;
                        var _loc16_:Object = _loc9_.rewardUser;
                        loop2:
                        while(true)
                        {
                           for(var _loc14_:String in _loc16_)
                           {
                              if(_loc2_ == _loc14_)
                              {
                                 _loc13_ = 0;
                                 break loop2;
                              }
                           }
                           _loc13_ = 1;
                           break;
                        }
                        break;
                     }
                     _loc8_++;
                  }
                  if(_loc13_ != -1)
                  {
                     _loc15_ = ItemVoManager.getIns().getTipsContentById(547).split(";");
                     _loc12_ = _loc15_[_loc13_];
                     if(_loc13_ == 0)
                     {
                        _loc10_ = _loc9_.vo.reward_subType;
                        _loc1_ = _loc9_.vo.reward_count;
                     }
                     else if(_loc13_ == 1)
                     {
                        _loc10_ = _loc9_.vo.base_subType;
                        _loc1_ = _loc9_.vo.base_count;
                     }
                     _loc6_ = ItemVoManager.getIns().getPropName(_loc10_);
                     _loc12_ = _loc12_.replace("num",_loc6_);
                     _loc3_["name"] = _loc9_.vo.name;
                     _loc3_["id"] = _loc10_;
                     _loc3_["str"] = _loc12_;
                     _loc3_["count"] = _loc1_;
                     _loc11_.push(_loc3_);
                  }
               }
            }
            myReward = _loc11_;
         }
         return myReward;
      }
      
      public function getWishData(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getWishPoolInfo",getWishDataBack,param1);
      }
      
      private function getWishDataBack(param1:Object) : void
      {
         WishPoolProxy.initData(param1);
         facade.sendNotification("OPEN_WP_WORLD");
         facade.sendNotification("UPDATE_WISH");
      }
      
      public function wish(param1:Object) : void
      {
         sendMessage("scene.activityHandler.wish",wishBack,param1);
      }
      
      private function wishBack(param1:Object) : void
      {
         WishPoolProxy.setData(currWorld,currCamp,param1.wishData);
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_WISH");
         this.alert(0,"许愿成功");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getWishReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_MY_REWARD");
      }
   }
}

