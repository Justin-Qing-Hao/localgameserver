package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import localfix.LocalStrongUI;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class FormationsManager extends Singleton
   {
      
      private var itemVo:ItemVo;
      
      private var data:Object;
      
      public function FormationsManager()
      {
         super();
      }
      
      public static function getIns() : FormationsManager
      {
         return Singleton.getIns(FormationsManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc4_:ItemVo = null;
         itemVo = new ItemVo();
         data = {};
         if(param1.hasOwnProperty("formation"))
         {
            _loc2_ = param1.formation;
            for(var _loc3_:String in _loc2_)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc2_[_loc3_]);
               this.addItemVo(_loc4_);
            }
         }
         this.addUserItemVo(itemVo);
      }
      
      public function addPersonItemVo(param1:Object, param2:UserVO) : void
      {
         var _loc5_:Object = null;
         var _loc4_:Object = null;
         var _loc6_:ItemVo = new ItemVo();
         if(param1.hasOwnProperty("formation"))
         {
            _loc5_ = param1.formation;
            for(var _loc7_:String in _loc5_)
            {
               _loc4_ = _loc5_[_loc7_];
               for(var _loc3_:String in _loc4_)
               {
                  if(_loc4_[_loc3_] is Number)
                  {
                     var _loc8_:String = _loc3_;
                     var _loc9_:Number = _loc6_[_loc8_] + _loc4_[_loc3_];
                     _loc6_[_loc8_] = _loc9_;
                  }
               }
            }
         }
         param2.updateItemHandler(_loc6_,1);
      }
      
      public function addItemVo(param1:ItemVo) : void
      {
         itemVo.hpMax += param1.hpMax;
         itemVo.atk += param1.atk;
         itemVo.reHP += param1.reHP;
         itemVo.hit += param1.hit;
         itemVo.critical += param1.critical;
         itemVo.lucky += param1.lucky;
         itemVo.mpMax += param1.mpMax;
         itemVo.phyDef += param1.phyDef;
         itemVo.reMP += param1.reMP;
         itemVo.dodge += param1.dodge;
         itemVo.toughness += param1.toughness;
         itemVo.guardian += param1.guardian;
         var _loc3_:String = param1.part;
         var _loc2_:Number = Number(_loc3_.substr(1));
         if(data[_loc2_] == null)
         {
            data[_loc2_] = {};
         }
         data[_loc2_][_loc3_] = param1;
      }
      
      public function removeItemVo(param1:ItemVo) : void
      {
         itemVo.hpMax -= param1.hpMax;
         itemVo.atk -= param1.atk;
         itemVo.reHP -= param1.reHP;
         itemVo.hit -= param1.hit;
         itemVo.critical -= param1.critical;
         itemVo.lucky -= param1.lucky;
         itemVo.mpMax -= param1.mpMax;
         itemVo.phyDef -= param1.phyDef;
         itemVo.reMP -= param1.reMP;
         itemVo.dodge -= param1.dodge;
         itemVo.toughness -= param1.toughness;
         itemVo.guardian -= param1.guardian;
         var _loc3_:String = param1.part;
         var _loc2_:Number = Number(_loc3_.substr(1));
         delete data[_loc2_][_loc3_];
      }
      
      public function get allItemVo() : ItemVo
      {
         return itemVo;
      }
      
      public function get configVos() : Array
      {
         var _loc1_:Array = Unify.vos("Formation");
         Unify.arraySortByParam(_loc1_,"id");
         return _loc1_;
      }
      
      public function getDataById(param1:Number) : Object
      {
         if(LocalStrongUI.scoring())
         {
            return LocalStrongUI.formation(param1);
         }
         return data[param1];
      }
      
      public function addUserItemVo(param1:ItemVo) : void
      {
         var vo:ItemVo = param1;
         var updateUserVo:* = function(param1:UserVO):void
         {
            if(param1)
            {
               param1.updateItemHandler(vo,1);
            }
         };
         updateUserVo(UserModelManager.getIns().playerUserVo1);
         updateUserVo(UserModelManager.getIns().playerUserVo2);
      }
      
      public function removeUserItemVo(param1:ItemVo) : void
      {
         var vo:ItemVo = param1;
         var updateUserVo:* = function(param1:UserVO):void
         {
            if(param1)
            {
               param1.updateItemHandler(vo,-1);
            }
         };
         updateUserVo(UserModelManager.getIns().playerUserVo1);
         updateUserVo(UserModelManager.getIns().playerUserVo2);
      }
      
      public function resetFormation(param1:Object) : void
      {
         if(param1 != null)
         {
            this.initData({"formation":param1});
         }
      }
   }
}

