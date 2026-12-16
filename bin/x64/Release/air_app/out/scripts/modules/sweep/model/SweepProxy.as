package modules.sweep.model
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.managers.ChapterRoleManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import modules.utils.Unify;
   
   public class SweepProxy extends RequestProxy
   {
      
      public static const NAME:String = "SweepProxy";
      
      public function SweepProxy(param1:String = null, param2:Object = null)
      {
         super("SweepProxy",param2);
      }
      
      public static function getLastIdByType(param1:int) : Number
      {
         var _loc4_:int = 0;
         var _loc3_:SweepVo = null;
         var _loc2_:Array = Unify.vos("Sweep");
         var _loc5_:int = -1;
         Unify.arraySortByParam(_loc2_,"id");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.type == param1)
            {
               if(Unify.isPassLevel(_loc3_.id))
               {
                  _loc5_ = Math.max(_loc3_.id,_loc5_);
               }
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.copyHandler.sweep",startBack,param1);
      }
      
      public function startChapter(param1:Object) : void
      {
         sendMessage("scene.chapterRoleHandler.chapterSweep",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         var _loc2_:LevelRecordVO = null;
         trace(param1);
         if(param1.dungeon)
         {
            _loc2_ = LevelModelManager.getIns().getRecordById(param1.dungeon.id);
            if(_loc2_)
            {
               _loc2_.dailyCount = param1.dungeon.dailyCount;
            }
         }
         if(param1.everyDaySetting)
         {
            EveryDaySetting.getIns().initData(param1);
         }
         BuffSceneManager.getIns().checkConsume(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         if(param1.chapter)
         {
            ChapterRoleManager.getIns().initData(param1);
         }
         facade.sendNotification("UPDATE_SWEEP",param1);
      }
      
      public function getHasEmptyPropbody(param1:SweepVo) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         if(param1.featherCount > 0)
         {
            _loc3_ = BagModelManager.getIns().featherEmptyNum;
            if(param1.featherCount > _loc3_)
            {
               alert(0,ItemVoManager.getIns().getTipReplace(509,param1.featherCount));
               return false;
            }
            return true;
         }
         if(param1.equCount > 0)
         {
            _loc4_ = BagModelManager.getIns().equimptEmptyNum;
            if(param1.equCount > _loc4_)
            {
               alert(0,ItemVoManager.getIns().getTipReplace(549,param1.equCount));
               return false;
            }
            return true;
         }
         _loc2_ = param1.showItem.split(";");
         return this.getHasEmptyBag(_loc2_);
      }
   }
}

