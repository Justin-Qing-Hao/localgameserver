package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.Singleton;
   import controllers.ClickRoleHead;
   import models.vo.UserVO;
   import models.vo.module.FashionVo;
   import models.vo.module.TitleVo;
   import models.vo.module.WardRobeVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class WardRobeManager extends Singleton
   {
      
      private var wardRobe:Object = {};
      
      public function WardRobeManager()
      {
         super();
      }
      
      public static function getIns() : WardRobeManager
      {
         return Singleton.getIns(WardRobeManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("wardRobe"))
         {
            wardRobe = param1.wardRobe;
         }
      }
      
      public function get wardRobeData() : Object
      {
         return wardRobe;
      }
      
      public function addActive(param1:Object) : void
      {
         var _loc3_:Object = null;
         if(param1.hasOwnProperty("wardRobe"))
         {
            _loc3_ = param1.wardRobe;
            for(var _loc2_:String in _loc3_)
            {
               wardRobe[_loc2_] = _loc3_;
            }
         }
      }
      
      public function hasActiveById(param1:int) : Boolean
      {
         return wardRobe[param1];
      }
      
      public function hasPutonById(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = ClickRoleHead.userVo.equipments.wardRobe;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(param1 == _loc2_[_loc3_])
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getVosByIndex(param1:int) : Array
      {
         switch(param1)
         {
            case 0:
               return getShowFashionIds(ClickRoleHead.userVo);
            case 1:
               return getShowEquipmentIds(ClickRoleHead.userVo);
            case 2:
               return getShowWingIds(ClickRoleHead.userVo);
            case 3:
               return getShowTitleIds(ClickRoleHead.userVo);
            case 4:
               return getShowEffectIds(ClickRoleHead.userVo);
            default:
               return getShowActives(ClickRoleHead.userVo);
         }
      }
      
      public function getShowActives(param1:UserVO) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:WardRobeVo = null;
         var _loc5_:int = Unify.getRoleFrame(param1.charId);
         var _loc3_:Array = Unify.vos("WardRobe");
         var _loc4_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc7_];
            if(hasActiveById(_loc6_.id) && (_loc6_.roleConditions == 0 || _loc6_.roleConditions == _loc5_))
            {
               _loc4_.push(_loc6_);
            }
            _loc7_++;
         }
         Unify.arraySortByParam(_loc4_,"order");
         return _loc4_;
      }
      
      public function getShowFashionIds(param1:UserVO) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:WardRobeVo = null;
         var _loc2_:int = Unify.getRoleFrame(param1.charId);
         var _loc3_:Array = Unify.vos("WardRobe");
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.type == "fashion")
            {
               if(_loc5_.roleConditions == _loc2_)
               {
                  _loc4_.push(_loc5_);
               }
            }
            _loc6_++;
         }
         Unify.arraySortByParam(_loc4_,"order");
         return _loc4_;
      }
      
      public function fashionCanActive(param1:int) : Boolean
      {
         var _loc8_:ItemVo = null;
         var _loc7_:int = 0;
         var _loc3_:FashionVo = null;
         var _loc5_:IIterator = BagModelManager.getIns().fashions.iterator;
         var _loc6_:FashionVo = Unify.vo(param1) as FashionVo;
         _loc5_.reset();
         var _loc2_:Vector.<ItemVo> = new Vector.<ItemVo>();
         while(_loc5_.hasNext())
         {
            _loc8_ = _loc5_.next() as ItemVo;
            _loc2_.push(_loc8_);
         }
         var _loc4_:UserVO = ClickRoleHead.userVo;
         _loc2_ = _loc2_.concat(_loc4_.equipments.fashions);
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc8_ = _loc2_[_loc7_];
            _loc3_ = Unify.vo(_loc8_.id) as FashionVo;
            if(_loc8_.expiredTime == -1)
            {
               if(_loc3_.originalFashionId == _loc6_.originalFashionId)
               {
                  return true;
               }
            }
            _loc7_++;
         }
         return false;
      }
      
      public function getShowWingIds(param1:UserVO) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:WardRobeVo = null;
         var _loc2_:int = Unify.getRoleFrame(param1.charId);
         var _loc3_:Array = Unify.vos("WardRobe");
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.type == "wing")
            {
               _loc4_.push(_loc5_);
            }
            _loc6_++;
         }
         Unify.arraySortByParam(_loc4_,"order");
         return _loc4_;
      }
      
      public function getShowTitleIds(param1:UserVO) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:WardRobeVo = null;
         var _loc2_:Array = Unify.vos("WardRobe");
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            if(_loc4_.type == "title")
            {
               if(_loc4_.isDoublePlayer)
               {
                  if(Unify.hasP2)
                  {
                     _loc3_.push(_loc4_);
                  }
               }
               else
               {
                  _loc3_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc3_,"order");
         return _loc3_;
      }
      
      public function getShowEffectIds(param1:UserVO) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:WardRobeVo = null;
         var _loc2_:Array = Unify.vos("WardRobe");
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            if(_loc4_.type == "entranceEffect")
            {
               if(_loc4_.isDoublePlayer)
               {
                  if(Unify.hasP2)
                  {
                     _loc3_.push(_loc4_);
                  }
               }
               else
               {
                  _loc3_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc3_,"order");
         return _loc3_;
      }

      private function getBodyWingFacades(param1:UserVO) : Array
      {
         var _loc2_:ItemVo = null;
         var _loc3_:Array = [];
         if(param1)
         {
            _loc2_ = param1.equipments.wing;
            if(_loc2_)
            {
               for(var _loc4_:String in _loc2_.facades)
               {
                  _loc3_.push(Unify.vo(_loc4_,"WardRobe"));
               }
            }
         }
         return _loc3_;
      }
      
      public function getShowEquipmentIds(param1:UserVO) : Array
      {
         var _loc8_:int = 0;
         var _loc9_:WardRobeVo = null;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc11_:int = param1.charId;
         _loc11_ = 2000 + Unify.getRoleFrame(_loc11_);
         var _loc4_:Array = Unify.vos("WardRobe");
         Unify.arraySortByParam(_loc4_,"dungeonId");
         var _loc13_:Array = [];
         var _loc2_:Object = {};
         var _loc14_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc9_ = _loc4_[_loc8_];
            _loc10_ = int(String(_loc9_.skinId).substr(0,4));
            if(_loc10_ == _loc11_)
            {
               if(_loc9_.type == "equipment")
               {
                  _loc14_.push(_loc9_);
               }
            }
            _loc8_++;
         }
         var _loc12_:int = 0;
         _loc2_[_loc12_] = [_loc14_[0],_loc14_[1],_loc14_[2]];
         _loc8_ = 3;
         while(_loc8_ < _loc14_.length)
         {
            _loc9_ = _loc14_[_loc8_];
            _loc6_ = _loc8_ + 1;
            _loc7_ = _loc8_ + 2;
            _loc2_[++_loc12_] = [_loc14_[_loc8_],_loc6_ < _loc14_.length ? _loc14_[_loc6_] : null,_loc7_ < _loc14_.length ? _loc14_[_loc7_] : null];
            _loc8_ += 3;
         }
         _loc14_.length = 0;
         for(var _loc5_:String in _loc2_)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               _loc14_.push(_loc3_[_loc8_]);
               _loc8_++;
            }
         }
         Unify.arraySortByParam(_loc14_,"order");
         return _loc14_;
      }
      
      public function inBodyWardBore(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:UserVO = ClickRoleHead.userVo;
         var _loc2_:Array = _loc3_.equipments.wardRobe;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(param1 == _loc2_[_loc4_])
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function inBodyWardBoreByPart(param1:String) : int
      {
         var _loc3_:UserVO = ClickRoleHead.userVo;
         return int(_loc3_.equipments[param1]);
      }
      
      public function getVipTitle() : TitleVo
      {
         var _loc3_:ItemVo = null;
         var _loc1_:TitleVo = null;
         var _loc4_:IIterator = BagModelManager.getIns().titles.iterator;
         _loc4_.reset();
         var _loc2_:Array = [];
         while(_loc4_.hasNext())
         {
            _loc2_.push(_loc4_.next());
         }
         _loc3_ = ClickRoleHead.userVo.equipments.title;
         if(_loc3_)
         {
            _loc2_.push(_loc3_);
         }
         for each(_loc3_ in _loc2_)
         {
            _loc1_ = getConfigVipTitle(_loc3_.id);
            if(_loc1_)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function getConfigVipTitle(param1:*) : TitleVo
      {
         var _loc2_:TitleVo = Unify.vo(param1,"Title");
         if(_loc2_.name.indexOf("VIP") == 0)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getCheckVipTitle(param1:int) : Boolean
      {
         var _loc2_:TitleVo = getConfigVipTitle(param1);
         return _loc2_ != null;
      }
   }
}

