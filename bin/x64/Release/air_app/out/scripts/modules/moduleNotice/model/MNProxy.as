package modules.moduleNotice.model
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.vo.module.ModuleNoticeVo;
   import modules.moduleNotice.utils.MNConst;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class MNProxy extends TaskProxy
   {
      
      public static const NAME:String = "MNProxy";
      
      public function MNProxy(param1:String = null, param2:Object = null)
      {
         super("MNProxy",param2);
      }
      
      public static function getCurrTask(param1:int = 1) : Object
      {
         var _loc3_:TaskDataVo = null;
         var _loc6_:int = 0;
         var _loc5_:ModuleNoticeVo = null;
         var _loc4_:Array = Unify.vos("ModuleNotice");
         var _loc2_:Array = TaskManager.getIns().moduleNoticeDatas;
         Unify.arraySortByParam(_loc4_,"order");
         Unify.arraySortByParam(_loc2_,"id");
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            _loc3_ = TaskManager.getIns().getModuleNoticeData(_loc5_.id);
            if(_loc3_ && _loc3_.status == param1)
            {
               return {
                  "configVo":_loc5_,
                  "taskVo":_loc3_,
                  "i":_loc6_
               };
            }
            _loc6_++;
         }
         return null;
      }
      
      public static function get isOpen() : Boolean
      {
         var _loc3_:TaskDataVo = null;
         var _loc2_:int = 0;
         var _loc1_:Array = TaskManager.getIns().moduleNoticeDatas;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            if(_loc3_.status != 3)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Array = TaskManager.getIns().moduleNoticeDatas;
         var _loc2_:int = int(param1.quest.id);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            if(_loc3_.id == _loc2_)
            {
               _loc3_.status = 3;
               break;
            }
            _loc5_++;
         }
         this.updateSaveData(param1);
         if(isOpen)
         {
            facade.sendNotification("UPDATE_MORE");
         }
         else
         {
            facade.sendNotification(MNConst.CLOSE_MAIN);
         }
      }
   }
}

