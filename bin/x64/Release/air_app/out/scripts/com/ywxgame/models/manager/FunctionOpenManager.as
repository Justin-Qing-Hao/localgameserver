package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.FunctionOpenVo;
   import models.vo.module.ItemVoManager;
   import modules.tool.model.ToolProxy;
   import modules.utils.Unify;
   
   public class FunctionOpenManager extends Singleton
   {
      
      private var datas:Array;
      
      public function FunctionOpenManager()
      {
         super();
      }
      
      public static function getIns() : FunctionOpenManager
      {
         return Singleton.getIns(FunctionOpenManager);
      }
      
      private function initData() : void
      {
         datas = ItemVoManager.getIns().getConfigVosByKey("FunctionOpen");
      }
      
      public function isOpenByVo(param1:FunctionOpenVo) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:ActivityVo = null;
         var _loc3_:ActivityVo = null;
         var _loc6_:ToolProxy = null;
         var _loc2_:int = 0;
         var _loc8_:Array = param1.name.split("__");
         if(_loc8_[0] == "whiteDragonTask")
         {
            if(!Unify.player || !Unify.player.p1 || !Unify.player.whiteDragon)
            {
               return false;
            }
            _loc4_ = Unify.player.p1.charId;
            if(Unify.getRoleFrame(_loc4_) != _loc8_[1])
            {
               return false;
            }
         }
         var _loc9_:Array = ["level","dungeonId","taskId","hideAfterDungeonId","roleConditions"];
         var _loc7_:Boolean = Unify.checkOpen(param1,_loc9_);
         if(param1)
         {
            if(param1.name == "union")
            {
               if(_loc7_ == false)
               {
                  if(UnionManager.getIns().myUnionId != "")
                  {
                     _loc7_ = true;
                  }
               }
            }
            if(param1.activityId > 0)
            {
               if(_loc7_)
               {
                  _loc5_ = ItemVoManager.getIns().getConfigVoById(param1.activityId,"Activity") as ActivityVo;
                  if(_loc5_)
                  {
                     _loc3_ = new ActivityVo();
                     _loc3_.buildFromObject(_loc5_.cloneToObject());
                     _loc6_ = new ToolProxy();
                     _loc3_ = _loc6_.getChangeTime(_loc3_);
                     _loc2_ = _loc3_.weekDay.indexOf(String(DateModelManager.getIns().week));
                     if(_loc2_ == -1)
                     {
                        _loc7_ = false;
                     }
                     else
                     {
                        _loc7_ = DateModelManager.getIns().isTimeWithin(_loc3_.showShelfTime,_loc3_.showUnderTime);
                     }
                  }
               }
            }
         }
         return _loc7_;
      }
      
      public function isOpenById(param1:int) : Boolean
      {
         var _loc2_:FunctionOpenVo = ItemVoManager.getIns().getConfigVoById(param1,"FunctionOpen") as FunctionOpenVo;
         return isOpenByVo(_loc2_);
      }
      
      public function isOpenByName(param1:String) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FunctionOpenVo = null;
         if(datas == null)
         {
            this.initData();
         }
         _loc3_ = 0;
         while(_loc3_ < datas.length)
         {
            _loc2_ = datas[_loc3_];
            if(_loc2_.name == param1)
            {
               break;
            }
            _loc3_++;
         }
         return isOpenByVo(_loc2_);
      }
   }
}

