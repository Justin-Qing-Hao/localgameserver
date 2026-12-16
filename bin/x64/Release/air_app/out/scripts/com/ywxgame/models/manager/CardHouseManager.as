package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ExtractConsumeVo;
   import models.vo.module.CardVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandformBoothVo;
   import models.vo.module.LandformVo;
   import models.vo.module.PropVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.cardHouse.model.BattleItemVo;
   import modules.cardHouse.model.CardItemVo;
   import modules.cardHouse.model.MapItemVo;
   import modules.cardHouse.model.ReleaseItemVo;
   import modules.utils.Unify;
   
   public class CardHouseManager extends Singleton
   {
      
      private var cardItemVos:Array;
      
      private var battleItemVos:Array;
      
      private var mapItemVos:Array;
      
      private var releaseItemVos:Array;
      
      private var mapData:Object;
      
      private var landFormBoothData:Object;
      
      private var landformPublish:Object = {};
      
      public function CardHouseManager()
      {
         super();
      }
      
      public static function getIns() : CardHouseManager
      {
         return Singleton.getIns(CardHouseManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("landform"))
         {
            initLandformData(param1.landform);
         }
         if(param1.hasOwnProperty("landformBooth"))
         {
            initLandformBoothData(param1.landformBooth);
         }
         if(param1.hasOwnProperty("landformPublish"))
         {
            landformPublish = param1.landformPublish;
         }
      }
      
      public function getRewardTimeDataById(param1:int) : Object
      {
         return landformPublish[param1];
      }
      
      public function initCardData() : void
      {
         var _loc9_:ItemVo = null;
         var _loc11_:int = 0;
         var _loc5_:CardVo = null;
         var _loc8_:ExtractConsumeVo = null;
         var _loc7_:int = 0;
         var _loc3_:CardItemVo = null;
         var _loc2_:PropVo = null;
         var _loc6_:ItemVo = null;
         var _loc1_:BagVO = BagModelManager.getIns().cards;
         var _loc4_:BagVO = BagModelManager.getIns().cardItems;
         cardItemVos = [];
         var _loc10_:Array = ItemVoManager.getIns().getConfigVosByKey("Card");
         Unify.arraySortByParam(_loc10_,"id",true);
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            _loc5_ = _loc10_[_loc11_];
            _loc8_ = new ExtractConsumeVo(_loc5_);
            _loc7_ = _loc8_.getItemId();
            _loc3_ = new CardItemVo();
            _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc7_) as PropVo;
            _loc9_ = _loc1_.getItemById(_loc5_.id);
            if(_loc9_)
            {
               _loc6_ = _loc4_.getItemById(_loc7_);
               _loc3_.setPropCard(_loc6_,_loc2_,_loc5_);
               _loc3_.setCardItemVo(_loc9_);
               this.pushCardItem(_loc3_);
            }
            else if(_loc5_.level == 1 && _loc5_.isShow == 1)
            {
               _loc6_ = _loc4_.getItemById(_loc7_);
               _loc3_.setPropCard(_loc6_,_loc2_,_loc5_);
               this.pushCardItem(_loc3_);
            }
            _loc11_++;
         }
         Unify.arraySortByParams(cardItemVos,["order","orderLevel","orderConfig"],true);
      }
      
      private function pushCardItem(param1:CardItemVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc2_:CardItemVo = null;
         var _loc4_:int = int(cardItemVos.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = cardItemVos[_loc5_];
            if(_loc2_.cardVo.originalCardId == param1.cardVo.originalCardId)
            {
               _loc3_ = true;
               break;
            }
            _loc5_++;
         }
         if(!_loc3_)
         {
            cardItemVos.push(param1);
         }
      }
      
      public function get ownAllCardData() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:CardItemVo = null;
         var _loc2_:Array = [];
         var _loc3_:int = int(cardItemVos.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = cardItemVos[_loc4_];
            if(_loc1_.cardItemVo)
            {
               _loc2_.push(_loc1_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getCardData(param1:int, param2:int) : Array
      {
         var cvo:CardItemVo;
         var type:int = param1;
         var own:int = param2;
         var pushVo:* = function(param1:CardItemVo):void
         {
            if(type == 0)
            {
               arr.push(param1);
            }
            else if(param1.cardVo.cardType == type)
            {
               arr.push(param1);
            }
         };
         var arr:Array = [];
         var len:int = int(cardItemVos.length);
         var i:int = 0;
         while(i < len)
         {
            cvo = cardItemVos[i];
            if(own == 0)
            {
               pushVo(cvo);
            }
            else if(cvo.cardItemVo || cvo.propItemVo)
            {
               pushVo(cvo);
            }
            i = i + 1;
         }
         return arr;
      }
      
      public function initLandformData(param1:Object) : void
      {
         if(param1)
         {
            mapData = param1;
            this.initMapData();
         }
      }
      
      public function pushMapData(param1:Object) : void
      {
         if(mapData == null)
         {
            mapData = {};
         }
         mapData[param1.id] = param1;
         this.initMapData();
      }
      
      private function initMapData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:LandformVo = null;
         var _loc3_:MapItemVo = null;
         mapItemVos = [];
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("Landform");
         var _loc2_:int = int(_loc1_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc3_ = new MapItemVo();
            _loc3_.landformVo = _loc4_;
            if(mapData.hasOwnProperty(_loc4_.id))
            {
               _loc3_.status = 1;
            }
            mapItemVos.push(_loc3_);
            _loc5_++;
         }
      }
      
      public function initLandformBoothData(param1:Object) : void
      {
         if(param1)
         {
            landFormBoothData = param1;
            this.initBoothData();
         }
      }
      
      public function pushBoothData(param1:Object) : void
      {
         if(landFormBoothData == null)
         {
            landFormBoothData = {};
         }
         landFormBoothData[param1.id] = param1;
         this.initBoothData();
      }
      
      private function initBoothData() : void
      {
         var _loc6_:int = 0;
         var _loc5_:LandformBoothVo = null;
         var _loc4_:BattleItemVo = null;
         var _loc2_:Object = null;
         battleItemVos = [];
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("LandformBooth");
         var _loc3_:int = int(_loc1_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = _loc1_[_loc6_];
            _loc4_ = new BattleItemVo();
            _loc4_.landformBoothVo = _loc5_;
            if(landFormBoothData.hasOwnProperty(_loc5_.id))
            {
               _loc2_ = landFormBoothData[_loc5_.id];
               _loc4_.userdata = _loc2_.userdata;
               _loc4_.status = 1;
               if(_loc4_.userdata.hasOwnProperty("landformId"))
               {
                  _loc4_.status = 2;
                  _loc4_.mapId = _loc4_.userdata.landformId;
               }
            }
            battleItemVos.push(_loc4_);
            _loc6_++;
         }
      }
      
      public function saveUserData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BattleItemVo = null;
         var _loc2_:int = int(battleItemVos.length);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = battleItemVos[_loc4_];
            if(_loc3_.landformBoothVo.id == param1.id)
            {
               _loc3_.status = 2;
               _loc3_.userdata = param1.userdata;
               _loc3_.mapId = _loc3_.userdata.landformId;
            }
            _loc4_++;
         }
      }
      
      public function initReleaseData(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:ReleaseItemVo = null;
         var _loc2_:Object = null;
         if(param1)
         {
            releaseItemVos = [];
            _loc5_ = param1.data as Array;
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = new ReleaseItemVo();
               _loc2_ = _loc5_[_loc4_];
               _loc3_.setData(_loc2_);
               releaseItemVos.push(_loc3_);
               _loc4_++;
            }
         }
      }
      
      public function get battles() : Array
      {
         return battleItemVos;
      }
      
      public function get maps() : Array
      {
         return mapItemVos;
      }
      
      public function get releases() : Array
      {
         return releaseItemVos;
      }
      
      public function checkMapById(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:MapItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < maps.length)
         {
            _loc2_ = maps[_loc3_];
            if(_loc2_.landformVo.id == param1)
            {
               if(_loc2_.status == 1)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function checkHasCard() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:CardItemVo = null;
         var _loc2_:int = int(cardItemVos.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = cardItemVos[_loc3_];
            if(_loc1_.cardItemVo)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getcardItemVo(param1:Number) : CardItemVo
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < cardItemVos.length)
         {
            if(CardItemVo(cardItemVos[_loc2_]).cardVo.originalCardId == param1)
            {
               return cardItemVos[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getBattleItemVoBy(param1:int) : BattleItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:BattleItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < this.battles.length)
         {
            _loc2_ = this.battles[_loc3_];
            if(_loc2_.landformBoothVo.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

