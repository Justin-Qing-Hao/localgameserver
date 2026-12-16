package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.vo.module.MonsterCardLevelVo;
   import models.vo.module.MonsterCardVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class MCardManager extends Singleton
   {
      
      private var data:Object;
      
      private var cardConfigVos:Array;
      
      private var itemVos:Vector.<ItemVo>;
      
      public function MCardManager()
      {
         super();
      }
      
      public static function getIns() : MCardManager
      {
         return Singleton.getIns(MCardManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:ItemVo = null;
         itemVos = new Vector.<ItemVo>();
         data = new Object();
         if(param1.hasOwnProperty("bossCard"))
         {
            if(param1.bossCard != null)
            {
               data = param1.bossCard;
            }
         }
         for(var _loc4_:String in data)
         {
            _loc3_ = data[_loc4_];
            _loc2_ = new ItemVo(_loc3_.monsterCardId,0);
            _loc2_.buildFromObject(_loc3_);
            this.itemVos.push(_loc2_);
         }
         cardConfigVos = Unify.vos("MonsterCard");
         cardConfigVos = Unify.getExtractArrayByName(cardConfigVos,"isOpen",2);
         Unify.arraySortByParam(cardConfigVos,"order");
      }
      
      public function get cardVos() : Array
      {
         var _loc6_:MonsterCardVo = null;
         var _loc5_:MonsterCardLevelVo = null;
         var _loc2_:Vector.<ConsumeVo> = undefined;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:ConsumeVo = null;
         for(var _loc7_:String in cardConfigVos)
         {
            _loc6_ = cardConfigVos[_loc7_];
            _loc6_.newOrder = 3;
            _loc5_ = MCardManager.getIns().getMonsterCardLevelVo(_loc6_.id);
            if(_loc5_)
            {
               _loc2_ = ConsumeManager.getIns().getShowValues(_loc5_);
               _loc3_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc1_ = _loc2_[0];
                  if(_loc1_.hasItem)
                  {
                     _loc3_++;
                  }
                  _loc4_++;
               }
               if(_loc5_.level > 0)
               {
                  _loc6_.newOrder = 2;
               }
               if(_loc3_ == _loc2_.length)
               {
                  _loc6_.newOrder = 1;
               }
            }
         }
         Unify.arraySortByParams(cardConfigVos,["newOrder","order"]);
         return cardConfigVos;
      }
      
      public function getBossLevel(param1:int) : int
      {
         if(data.hasOwnProperty(param1))
         {
            return data[param1]["level"];
         }
         return 0;
      }
      
      public function getMonsterCardLevelVo(param1:int) : MonsterCardLevelVo
      {
         return Unify.vo(param1 + "_" + getBossLevel(param1),"MonsterCardLevel") as MonsterCardLevelVo;
      }
      
      public function get cardItemVos() : Vector.<ItemVo>
      {
         return this.itemVos;
      }
   }
}

