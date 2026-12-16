package com.ywxgame.controller
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GotoBattleCheckCmd extends BasicCommand
   {
      
      public function GotoBattleCheckCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:LevelRecordVO = null;
         var _loc7_:int = 0;
         var _loc5_:LevelConfigVO = null;
         "CMD_GO_TO_BATTLE_CHECK";
         var _loc2_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(int(param1.getBody()));
         if(_loc2_.difficult == 1)
         {
            _loc6_ = ItemVoManager.getIns().getLevelRecordById(_loc2_.id);
            if(_loc6_.dailyCount >= _loc2_.dailyCountMax)
            {
               this.alert(0,"挑战次数已用尽");
               return;
            }
         }
         var _loc4_:Array = _loc2_.prevId.split(";");
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = ItemVoManager.getIns().getLevelConfigVo(int(_loc4_[_loc7_]));
            if(ItemVoManager.getIns().isPassLevel(_loc5_.id))
            {
               _loc3_++;
            }
            _loc7_++;
         }
         if(_loc3_ == _loc4_.length)
         {
            CommandModelManager.goToBattle(_loc2_.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            alert(0,"必须先通关" + _loc5_.name);
         }
      }
   }
}

