package com.ywxgame.models.manager
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.BuffServerVo;
   import models.managers.DateModelManager;
   
   public class BuffSceneManager extends Singleton
   {
      
      private var data:Object = {};
      
      private var param:Object;
      
      private var vos:Array;
      
      private var facade:ApplicationFacade = ApplicationFacade.getInstance();
      
      public function BuffSceneManager()
      {
         super();
      }
      
      public static function getIns() : BuffSceneManager
      {
         return Singleton.getIns(BuffSceneManager);
      }
      
      public function setParam(param1:Object) : void
      {
         param = null;
         if(param1.hasOwnProperty("give"))
         {
            param = {"addId":param1.give["0"].subType};
         }
      }
      
      public function initData(param1:Object, param2:Boolean = true) : void
      {
         data = param1;
         if(param2)
         {
            DateModelManager.getIns().requestTime(backTimeHandler);
         }
         else
         {
            backTimeHandler(0);
         }
      }
      
      private function backTimeHandler(param1:Number) : void
      {
         var _loc5_:BuffServerVo = null;
         var _loc4_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:BuffServerVo = null;
         vos = [];
         for(var _loc6_:String in data)
         {
            _loc5_ = new BuffServerVo();
            _loc5_.buildFromObject(data[_loc6_]);
            _loc4_ = false;
            if(_loc5_.ctype > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < vos.length)
               {
                  _loc2_ = vos[_loc3_];
                  if(_loc2_.ctype == _loc5_.ctype)
                  {
                     _loc4_ = true;
                     break;
                  }
                  _loc3_++;
               }
            }
            if(!_loc4_)
            {
               vos.push(_loc5_);
            }
         }
         facade.sendNotification("UPDATE_BUFF",param);
      }
      
      public function getBuffById(param1:int) : BuffServerVo
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < vos.length)
         {
            if(vos[_loc2_].buffId == param1)
            {
               return vos[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function removeBuffById(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < vos.length)
         {
            if(vos[_loc2_].buffId == param1)
            {
               vos.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         param = {"removeId":param1};
         facade.sendNotification("UPDATE_BUFF",param);
      }
      
      public function hasMonthCardBuff() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < vos.length)
         {
            if(vos[_loc1_].type == 999)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkConsume(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(BuffSceneManager.getIns().hasMonthCardBuff())
         {
            if(param1.consume)
            {
               _loc2_ = 0;
               while(_loc2_ < param1.consume.length)
               {
                  if(param1.consume[_loc2_].subType == "sweepEnergy")
                  {
                     param1.consume.splice(_loc2_,1);
                     break;
                  }
                  _loc2_++;
               }
            }
         }
      }
      
      public function get buffServerVos() : Array
      {
         SimpleTextLog.getIns().log2("BuffSceneManager.getIns().buffServerVos",vos);
         return vos;
      }
   }
}

