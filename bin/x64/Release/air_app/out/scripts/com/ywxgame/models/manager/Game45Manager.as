package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.vo.module.DragonTreasureHelperVo;
   import modules.utils.Unify;
   
   public class Game45Manager extends Singleton
   {
      
      private var data:Object;
      
      private var step:Array;
      
      private var stepIndex:int = 0;
      
      private var currData:Object;
      
      private var help:DragonTreasureHelperVo;
      
      public function Game45Manager()
      {
         super();
      }
      
      public static function getIns() : Game45Manager
      {
         return Singleton.getIns(Game45Manager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.dragonTreasure)
         {
            this.data = param1.dragonTreasure;
         }
         if(!help)
         {
            help = Unify.vo(1,"DragonTreasureHelper");
         }
      }
      
      public function get currMapName() : String
      {
         return "DragonTreasureMap_" + this.data.map || "1";
      }
      
      public function get currPos() : int
      {
         return this.data.pos - 1;
      }
      
      public function setStep(param1:Object) : void
      {
         this.stepIndex = 0;
         this.step = param1 as Array || [];
      }
      
      public function hasNext() : Boolean
      {
         return this.stepIndex < this.step.length;
      }
      
      public function getNext() : Object
      {
         currData = this.step[this.stepIndex++];
         this.data.pos = currData.endPos;
         this.data.map = currData.map;
         return currData;
      }
      
      public function getCurr() : Object
      {
         return currData;
      }
      
      public function get helpVo() : DragonTreasureHelperVo
      {
         return help;
      }
      
      public function log() : String
      {
         if(currData)
         {
            return "地图:" + currMapName + ",当前:" + currData.start + ",前进:" + currData.point + ",结束:" + currData.endPos;
         }
         return "地图:" + currMapName + ",当前:" + (currPos + 1);
      }
   }
}

