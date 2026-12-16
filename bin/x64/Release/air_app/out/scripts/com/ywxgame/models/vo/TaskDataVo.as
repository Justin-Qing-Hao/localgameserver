package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class TaskDataVo extends VoBasic
   {
      
      public var id:int;
      
      public var progress:Object = {};
      
      public var status:int = 0;
      
      public var taskClass:int = 0;
      
      private var _config:Object;
      
      private var _order:int = 0;
      
      public function TaskDataVo()
      {
         super();
      }
      
      public function get label() : int
      {
         return TaskProxy.getTaskLabel(id);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.updateFromObject(param1);
         if(label == 91)
         {
            _config = Unify.vo(id,"DragonTreasureTask");
         }
         else if(label == 87)
         {
            _config = Unify.vo(id,"TreeWaterTask");
         }
         else if(label == 84 || label == 85)
         {
            _config = Unify.vo(id,"WhiteDragonTask");
         }
      }
      
      public function get isNoComplete() : Boolean
      {
         return status == 1;
      }
      
      public function get isCanGetReward() : Boolean
      {
         return status == 2;
      }
      
      public function get isCanGetComplete() : Boolean
      {
         return status == 3;
      }
      
      public function get config() : Object
      {
         return _config;
      }
      
      public function set config(param1:Object) : void
      {
         _config = param1;
      }
      
      public function get order() : int
      {
         if(_config)
         {
            _order = _config.order;
            if(status == 2)
            {
               _order = 0;
            }
            else if(status == 3)
            {
               _order = 9999999;
            }
         }
         return _order;
      }
   }
}

