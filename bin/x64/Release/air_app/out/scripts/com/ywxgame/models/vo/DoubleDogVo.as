package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class DoubleDogVo extends VoBasic
   {
      
      public var dog_1:int = 0;
      
      public var dog_2:int = 0;
      
      public var dog_3:int = 0;
      
      public var dog_4:int = 0;
      
      public var dog_5:int = 0;
      
      public var dog_6:int = 0;
      
      public var dog_7:int = 0;
      
      public var dog_8:int = 0;
      
      public var dog_9:int = 0;
      
      public var dog_10:int = 0;
      
      public var dog_11:int = 0;
      
      public var dogPos:Object = {};
      
      public var codeLog:Array = [];
      
      public var cnt:int = 0;
      
      public var yuanbao:int = 0;
      
      public var getPoolRewardTime:Number = 0;
      
      public function DoubleDogVo()
      {
         super();
      }
      
      public function addDog(param1:String) : void
      {
         var _loc2_:Object = this.cloneToObject();
         _loc2_[param1]++;
         this.buildFromObject(_loc2_);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         this.codeLog = param1.codeLog || [];
      }
   }
}

