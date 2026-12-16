package com.ywxgame.models.vo.tongtianRiver
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.TTRManager;
   import models.GameData;
   
   public class TTRShipVo extends VoBasic
   {
      
      public var goodId:Number;
      
      public var shipId:Number;
      
      public var uid:Number;
      
      public var hireUid:String;
      
      public var hireName:String = "无";
      
      public var startTime:Number;
      
      public var endTime:Number;
      
      public var escortTime:Number;
      
      public var robEvents:Array = [];
      
      public var userDataVo:TTRUserDataVo;
      
      public function TTRShipVo(param1:Object)
      {
         super();
         this.buildFromObject(param1);
         userDataVo = new TTRUserDataVo(param1.userdata);
      }
      
      public function get isFirstArea() : Boolean
      {
         var _loc1_:Number = (escortTime - (endTime - GameData.serverTime) / 1000) / 60;
         return _loc1_ < TTRManager.getIns().commonVo.firstArea;
      }
      
      public function get isThirdArea() : Boolean
      {
         var _loc1_:Number = (endTime - GameData.serverTime) / 1000 / 60;
         return _loc1_ < TTRManager.getIns().commonVo.thirdArea;
      }
      
      public function get isRobMax() : Boolean
      {
         return robEvents.length >= TTRManager.getIns().commonVo.robMax;
      }
      
      public function get shipSkin() : int
      {
         var _loc1_:String = String(goodId);
         return int(_loc1_.substr(_loc1_.length - 1));
      }
   }
}

