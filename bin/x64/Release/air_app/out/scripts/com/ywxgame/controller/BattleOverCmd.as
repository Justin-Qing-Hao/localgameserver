package com.ywxgame.controller
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetTowerManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BattleOverCmd extends BasicCommand
   {
      
      public function BattleOverCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_BATTLE_OVER";
         var _loc2_:String = param1.getType();
         var _loc3_:Object = param1.getBody();
         var _loc4_:String = _loc2_;
         if("petTower" === _loc4_)
         {
            EveryDaySetting.getIns().initData(_loc3_);
            PetTowerManager.getIns().updatePetDungeonSetting(_loc3_);
         }
      }
   }
}

