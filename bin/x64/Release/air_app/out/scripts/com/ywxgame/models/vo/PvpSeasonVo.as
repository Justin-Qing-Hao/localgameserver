package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PvpGradeVo;
   
   public class PvpSeasonVo extends VoBasic
   {
      
      public var level:Number = 1;
      
      public var score:Number = 0;
      
      public var win:Number = 0;
      
      public var winMax:Number = 0;
      
      public var fail:Number = 0;
      
      public var pvpProtectRemainNum:Number = 0;
      
      public var reward:Object = {};
      
      public var log:Array = [];
      
      public var fightPower:Number;
      
      public function PvpSeasonVo()
      {
         super();
      }
      
      public function get total() : Number
      {
         return win + fail;
      }
      
      public function get winProgress() : Number
      {
         if(total == 0)
         {
            return 0;
         }
         return Math.floor(win / total * 100);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         win = winMax = fail = score = 0;
         level = 1;
         reward = {};
         super.buildFromObject(param1);
         log = param1.log;
         this.fightPower = param1.fightPower;
      }
      
      public function get pvpGarde() : PvpGradeVo
      {
         return ItemVoManager.getIns().getConfigVoById(level,"PvpGrade") as PvpGradeVo;
      }
      
      public function get pvpProtectNum() : int
      {
         var _loc1_:int = pvpProtectRemainNum - 1;
         return _loc1_ > 0 ? _loc1_ : 0;
      }
   }
}

