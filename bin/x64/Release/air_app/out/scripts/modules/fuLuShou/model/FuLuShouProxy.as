package modules.fuLuShou.model
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import localfix.LocalDailyUI;
   import models.proxys.RequestProxy;
   
   public class FuLuShouProxy extends RequestProxy
   {
      
      public static const NAME:String = "FuLuShouProxy";
      
      public function FuLuShouProxy(param1:String = null, param2:Object = null)
      {
         super("FuLuShouProxy",param2);
      }
      
      public function sweep(param1:Object) : void
      {
         if(LocalDailyUI.isLocal())
         {
            LocalDailyUI.sweepBlessing(int(param1.mid),sweepBack);
            return;
         }
         sendMessage("scene.copyHandler.sweepBuffCopy",sweepBack,param1);
      }
      
      private function sweepBack(param1:Object) : void
      {
         var _loc2_:LevelRecordVO = null;
         if(param1.dungeon)
         {
            _loc2_ = LevelModelManager.getIns().getRecordById(param1.dungeon.id);
            if(_loc2_)
            {
               _loc2_.dailyCount = param1.dungeon.dailyCount;
            }
            LocalDailyUI.applyDailyCount(param1.dungeon);
         }
         if(param1.buffs)
         {
            param1.give = [{
               "data":param1.buffs,
               "type":"buff",
               "subType":param1.buffId
            }];
         }
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_NUM");
      }
   }
}

