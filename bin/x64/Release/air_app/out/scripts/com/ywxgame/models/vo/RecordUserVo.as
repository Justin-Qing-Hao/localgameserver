package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class RecordUserVo extends VoBasic
   {
      
      public var status:int;
      
      public var createTime:Number;
      
      public var lastLoginTime:Number;
      
      public var blockTime:Number;
      
      public var _id:String;
      
      public var index:int;
      
      public var p1:RecordPlayerVo;
      
      public var p2:RecordPlayerVo;
      
      public var sceneId:int = 1;
      
      public var actOpen:Object = {};
      
      public function RecordUserVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.hasOwnProperty("p1"))
         {
            p1 = createPlayerVo(param1.p1);
         }
         if(param1.hasOwnProperty("p2"))
         {
            p2 = createPlayerVo(param1.p2);
         }
      }
      
      private function createPlayerVo(param1:Object) : RecordPlayerVo
      {
         var _loc2_:RecordPlayerVo = new RecordPlayerVo();
         _loc2_.buildFromObject(param1);
         return _loc2_;
      }
   }
}

