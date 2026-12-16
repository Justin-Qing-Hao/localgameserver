package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.BuffSceneManager;
   import flash.events.Event;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   
   public class BuffServerVo extends VoBasic
   {
      
      public var buffId:int;
      
      public var cnt:int;
      
      public var effectType:int;
      
      public var endTime:Number;
      
      public var type:int;
      
      public var effectValue:Number = 0;
      
      private var isPercent:int;
      
      private var timer:ITime;
      
      public var ctype:int;
      
      public function BuffServerVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BuffSceneConfigVo = null;
         var _loc2_:int = 0;
         super.buildFromObject(param1);
         _loc4_ = 0;
         while(_loc4_ < cnt)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(buffId,"BuffScene") as BuffSceneConfigVo;
            isPercent = _loc3_.isPercent;
            effectValue += _loc3_.buffEffect;
            this.ctype = _loc3_.ctype;
            _loc4_++;
         }
         if(endTime > 0)
         {
            _loc2_ = (endTime - GameData.serverTime) / 1000;
            timer = TimeFactory.getIns().createTime("buff" + buffId);
            TimeAbstract(timer).addEventListener("complete",onComplete);
            _loc2_ = _loc2_ < 0 ? 1 : _loc2_;
            timer.setTimeStart(_loc2_);
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         BuffSceneManager.getIns().removeBuffById(buffId);
      }
      
      public function get retime() : String
      {
         var _loc1_:* = null;
         if(endTime == -1)
         {
            return "永久";
         }
         return DateModelManager.getIns().getTimeStringByNumber(timer.time);
      }
      
      public function get totalTime() : Number
      {
         if(endTime == -1)
         {
            return -1;
         }
         return timer.time;
      }
      
      public function get nowTime() : Number
      {
         return 0;
      }
      
      public function get buffValue() : String
      {
         if(isPercent == 1)
         {
            return effectValue * 100 + "%";
         }
         return effectValue + "";
      }
   }
}

