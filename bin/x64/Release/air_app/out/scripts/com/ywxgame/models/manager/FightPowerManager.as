package com.ywxgame.models.manager
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PowerAttributeVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   
   public class FightPowerManager extends Singleton
   {
      
      private var backFun:Function;
      
      private var backFuns:Dictionary = new Dictionary();
      
      private var fights:Dictionary = new Dictionary();
      
      private var isMore:Boolean;
      
      private var facade:ApplicationFacade = ApplicationFacade.getInstance();
      
      private var _p1CurrentFight:Number = 0;
      
      private var _p2CurrentFight:Number = 0;
      
      public function FightPowerManager()
      {
         super();
      }
      
      public static function getIns() : FightPowerManager
      {
         return Singleton.getIns(FightPowerManager);
      }
      
      public function set p1CurrentFight(param1:Number) : void
      {
         _p1CurrentFight = param1;
      }
      
      public function get p1CurrentFight() : Number
      {
         return _p1CurrentFight;
      }
      
      public function get p2CurrentFight() : Number
      {
         return _p2CurrentFight;
      }
      
      public function get currentFight() : Number
      {
         var _loc1_:Number = p1CurrentFight;
         var _loc2_:int = SeverStoreManager.getIns().getIsJoin();
         if(_loc2_ == 1)
         {
            _loc1_ = p2CurrentFight;
         }
         return _loc1_;
      }
      
      public function get currentFightPrower() : Number
      {
         var _loc1_:Number = p1CurrentFight;
         var _loc2_:int = SeverStoreManager.getIns().getIsJoin();
         if(_loc2_ == 1)
         {
            _loc1_ = p2CurrentFight;
         }
         return _loc1_;
      }
      
      public function get currentUserCharId() : Number
      {
         var _loc1_:Number = UserModelManager.getIns().playerUserVo1.charId;
         var _loc2_:int = SeverStoreManager.getIns().getIsJoin();
         if(_loc2_ == 1)
         {
            _loc1_ = UserModelManager.getIns().playerUserVo2.charId;
         }
         return _loc1_;
      }
      
      public function checkFightPowerById(param1:int) : Boolean
      {
         var _loc2_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(param1);
         if(currentFightPrower < _loc2_.powerMin2)
         {
            CreateComponent.createAutoWarnBar("战力不足");
            return false;
         }
         return true;
      }
      
      public function getFightPower(param1:Function) : void
      {
         this.backFun = param1;
         requestData();
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.characterHandler.getPower",{},backRequestData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      protected function backRequestData(param1:Object) : void
      {
         try
         {
            _p1CurrentFight = param1.p1;
            if(param1.hasOwnProperty("p2"))
            {
               _p2CurrentFight = param1.p2;
            }
         }
         catch(error:Error)
         {
         }
         if(this.backFun != null)
         {
            this.backFun(param1);
         }
      }
      
      public function clearFights() : void
      {
         backFuns = new Dictionary();
         fights = new Dictionary();
      }
      
      public function getPetFightPower(param1:Function, param2:Object, param3:Boolean = false) : void
      {
         this.isMore = param3;
         if(!facade.retrieveMediator("petEquip"))
         {
            if(param3)
            {
               if(backFuns[param2.entityId] != null)
               {
                  backFuns[param2.entityId](fights[param2.entityId]);
                  return;
               }
               backFuns[param2.entityId] = param1;
            }
            else
            {
               this.backFun = param1;
            }
            requestPetData(param2);
         }
      }
      
      private function requestPetData(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.petHandler.getPetFightPower",param1,backRequestPetData);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      protected function backRequestPetData(param1:Object) : void
      {
         if(isMore)
         {
            backFun = backFuns[param1.entityId];
            fights[param1.entityId] = param1;
            if(Boolean(backFun))
            {
               this.backFun(param1);
            }
         }
         else if(Boolean(backFun))
         {
            this.backFun(param1);
         }
      }
      
      public function getFightPowerByObject(param1:Object) : int
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         return getFightPowerByItemVo(_loc2_);
      }
      
      public function getFightPowerByItemVo(param1:ItemVo) : int
      {
         var _loc3_:PowerAttributeVo = ItemVoManager.getIns().getConfigVoById(1,"PowerAttribute") as PowerAttributeVo;
         var _loc2_:Number = param1.hpMax * _loc3_.hpMax + param1.mpMax * _loc3_.mpMax + param1.atk * _loc3_.atk + param1.phyDef * _loc3_.phyDef + param1.hit * _loc3_.hit + param1.dodge * _loc3_.dodge;
         _loc2_ += param1.critical * _loc3_.critical + param1.toughness * _loc3_.toughness + param1.lucky * _loc3_.lucky + param1.guardian * _loc3_.guardian + param1.reHP * _loc3_.reHP + param1.reMP * _loc3_.reMP;
         return Math.round(_loc2_);
      }
      
      public function getFightPowerPet(param1:Object) : int
      {
         var _loc3_:PowerAttributeVo = ItemVoManager.getIns().getConfigVoById(2,"PowerAttribute") as PowerAttributeVo;
         var _loc2_:Number = param1.hpMax * _loc3_.hpMax + param1.mpMax * _loc3_.mpMax + param1.atk * _loc3_.atk + param1.phyDef * _loc3_.phyDef + param1.hit * _loc3_.hit + param1.dodge * _loc3_.dodge;
         _loc2_ += param1.critical * _loc3_.critical + param1.toughness * _loc3_.toughness + param1.lucky * _loc3_.lucky + param1.guardian * _loc3_.guardian + param1.reHP * _loc3_.reHP + param1.reMP * _loc3_.reMP;
         return Math.round(_loc2_);
      }
      
      public function checkFight(param1:Number) : Boolean
      {
         if(currentFight >= param1)
         {
            return true;
         }
         CreateComponent.createAutoWarnBar("战力不足");
         return false;
      }
      
      public function get bestHeightFight() : Number
      {
         return Math.max(_p1CurrentFight,_p2CurrentFight);
      }
   }
}

