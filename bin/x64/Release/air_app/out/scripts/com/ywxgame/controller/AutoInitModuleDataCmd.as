package com.ywxgame.controller
{
   import com.ywxgame.models.manager.CardHouseManager;
   import models.vo.module.AutoInitVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AutoInitModuleDataCmd extends BasicCommand
   {
      
      private var module:String;
      
      public function AutoInitModuleDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:int = 0;
         var _loc4_:AutoInitVo = null;
         var _loc2_:Object = null;
         "CMD_INIT_CARD_HOUSE";
         module = String(param1.getBody());
         var _loc6_:Array = ItemVoManager.getIns().getConfigVosByKey("AutoInit");
         Unify.arraySortByParam(_loc6_,"id");
         var _loc3_:int = int(_loc6_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = _loc6_[_loc5_];
            _loc2_ = JSON.parse(_loc4_.param);
            _loc2_["isInit"] = 1;
            if(module == _loc4_.module)
            {
               sendMessage(_loc4_.agreement,backFun,_loc2_);
            }
            _loc5_++;
         }
      }
      
      private function backFun(param1:Object) : void
      {
         if(module == "cardHouse")
         {
            if(param1.landformBooth)
            {
               CardHouseManager.getIns().pushBoothData(param1.landformBooth);
            }
            else if(param1.landform)
            {
               CardHouseManager.getIns().pushMapData(param1.landform);
            }
            else
            {
               facade.sendNotification("CMD_GIVE_ITEM",param1);
               facade.sendNotification("CMD_CONSUME_ITEM",param1);
               CardHouseManager.getIns().initCardData();
            }
         }
      }
   }
}

