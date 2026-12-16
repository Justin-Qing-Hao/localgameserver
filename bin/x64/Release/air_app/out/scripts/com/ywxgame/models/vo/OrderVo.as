package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class OrderVo extends VoBasic
   {
      
      public var id:Number;
      
      public var series:Number;
      
      public var order:int;
      
      public var orderConfig:int = 0;
      
      public var entityId:String;
      
      public var isUpdate:Boolean;
      
      public var pNum:int = -1;
      
      public function OrderVo(param1:Number, param2:int = 0, param3:String = null, param4:int = 1)
      {
         super();
         this.id = param1;
         this.order = param2;
         this.entityId = param3;
         this.series = param4;
      }
   }
}

