package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import localfix.LocalStrongUI;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.HaloFacadeVo;
   import models.vo.module.HaloHelperVo;
   import models.vo.module.HaloVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class HaloManager extends Singleton
   {
      
      private var _helpVo:HaloHelperVo;
      
      private var _itemVo:ItemVo;
      
      private var _haloMoney:Number = 0;
      
      private var data:Object;
      
      public function HaloManager()
      {
         super();
      }
      
      public static function getIns() : HaloManager
      {
         return Singleton.getIns(HaloManager);
      }
      
      public static function getHaloFacade(param1:int, param2:Object) : Number
      {
         if(param1 <= 0 || !param2 || !param2.bag)
         {
            return -1;
         }
         var equipped:Object = param2.bag[param1];
         return equipped && equipped.haloFacade > 0 ? Number(equipped.haloFacade) : -1;
      }
      
      public function initData(param1:Object) : void
      {
         data = param1.halo || {};
         _haloMoney = data.haloMoney;
         if(_helpVo == null)
         {
            _helpVo = Unify.vo(1,"HaloHelper");
            _itemVo = getHaloAllAttribute(data.bag);
            this.addBody();
         }
         else
         {
            this.removeBody();
            _itemVo = getHaloAllAttribute(data.bag);
            this.addBody();
         }
      }
      
      public function addPersonItemVo(param1:Object, param2:UserVO) : void
      {
         var _loc3_:ItemVo = null;
         if(param1.hasOwnProperty("halo"))
         {
            if(param1.halo.bag)
            {
               _loc3_ = _loc3_ = getHaloAllAttribute(param1.halo.bag);
               param2.updateItemHandler(_loc3_,1);
            }
         }
      }
      
      private function addBody() : void
      {
         if(_itemVo)
         {
            UserModelManager.getIns().playerUserVo1.equipments.addItem(_itemVo);
            if(UserModelManager.getIns().playerUserVo2)
            {
               UserModelManager.getIns().playerUserVo2.equipments.addItem(_itemVo);
            }
         }
      }
      
      private function removeBody() : void
      {
         if(_itemVo)
         {
            UserModelManager.getIns().playerUserVo1.equipments.removeItem(_itemVo);
            if(UserModelManager.getIns().playerUserVo2)
            {
               UserModelManager.getIns().playerUserVo2.equipments.removeItem(_itemVo);
            }
         }
      }
      
      public function get helpVo() : HaloHelperVo
      {
         return _helpVo;
      }
      
      public function getActiveHalo(param1:int) : Object
      {
         if(LocalStrongUI.scoring())
         {
            return LocalStrongUI.halo(param1);
         }
         return data.bag[param1];
      }
      
      public function getHaloTrainIsActive(param1:int, param2:String) : Boolean
      {
         var _loc4_:Object = null;
         var _loc3_:Boolean = false;
         var _loc5_:Object = getActiveHalo(param1);
         if(_loc5_)
         {
            _loc4_ = _loc5_.train || {};
            return _loc4_.hasOwnProperty(param2);
         }
         return _loc3_;
      }
      
      public function getHaloAllAttribute(param1:Object = null) : ItemVo
      {
         if(!param1)
         {
            param1 = data.bag;
         }
         var _loc2_:ItemVo = new ItemVo(230000001);
         for each(var _loc3_:Object in param1)
         {
            for(var _loc4_:String in _loc3_)
            {
               if(_loc4_ != "train" && _loc2_.hasOwnProperty(_loc4_))
               {
                  var _loc5_:String = _loc4_;
                  var _loc6_:Number = _loc2_[_loc5_] + _loc3_[_loc4_];
                  _loc2_[_loc5_] = _loc6_;
               }
            }
         }
         return _loc2_;
      }
      
      public function setBody(param1:Number) : void
      {
         data.body = param1;
      }
      
      public function getBody() : Number
      {
         return data.body;
      }
      
      public function getMyHaloFacade(param1:int) : Number
      {
         var _loc2_:Object = getActiveHalo(param1);
         if(_loc2_)
         {
            return _loc2_.haloFacade;
         }
         return -1;
      }
      
      public function updateRewardRemain(param1:int) : void
      {
         data.haloRewardCnt = param1;
      }
      
      public function get rewardRemain() : int
      {
         return int(data.haloRewardCnt || 0);
      }
      
      public function get hasRemain() : Boolean
      {
         if(rewardRemain > 0)
         {
            return true;
         }
         CreateComponent.createAutoWarnBar("剩余奖励次数不足");
         return false;
      }
      
      public function get haloMoney() : Number
      {
         return _haloMoney;
      }
      
      public function updateHaloMoney(param1:int) : void
      {
         _haloMoney += param1;
      }
      
      public function checkHaloFacade(param1:HaloVo) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         if(param1)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.facadeId.length)
            {
               _loc2_ = int(param1.facadeId[_loc4_]);
               _loc3_ = haloFcadeActiveById(param1.id,_loc2_);
               if(_loc3_)
               {
                  return true;
               }
               _loc4_++;
            }
         }
         return false;
      }
      
      public function haloFcadeActiveById(param1:int, param2:int) : Boolean
      {
         var _loc5_:ItemVo = null;
         var _loc6_:HaloFacadeVo = null;
         var _loc3_:ConsumeVo = null;
         var _loc4_:Object = HaloManager.getIns().getActiveHalo(param1);
         if(_loc4_)
         {
            _loc5_ = new ItemVo();
            _loc5_.buildFromObject(_loc4_);
            if(!_loc5_.facades[param2])
            {
               _loc6_ = ItemVoManager.getIns().getConfigVoById(param2,"HaloFacade") as HaloFacadeVo;
               if(_loc6_ && _loc6_.consume_type != "-1")
               {
                  _loc3_ = ConsumeManager.getIns().getConsumeVoById(int(_loc6_.consume_subType),int(_loc6_.consume_count));
                  if(_loc3_.hasItem)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
   }
}

