package com.wdcgame.engine.model.drops
{
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   import models.vo.DropVO;
   
   public class DropParamBase extends VoBasic
   {
      
      public var DropVo:Object;
      
      public var Position:Vector2D;
      
      public var GlobalPoint:Object;
      
      public var PickGlobalPoint:Point;
      
      public var WhoPick:Object;
      
      public var PlayerUID:Number;
      
      public var onSyncFinish:Function;
      
      public function DropParamBase(param1:Object, param2:Vector2D, param3:Object, param4:Number)
      {
         super();
         DropVo = param1;
         Position = param2;
         GlobalPoint = param3;
         this.PlayerUID = param4;
      }
      
      public static function BuildFromObject(param1:Object) : Object
      {
         var _loc2_:DropVO = new DropVO();
         _loc2_.buildFromObject(param1.DropVo);
         return new DropParamBase(_loc2_,Vector2D.weak(param1.Position.x,param1.Position.y),param1.GlobalPoint,param1.PlayerUID);
      }
      
      override public function cloneToObject() : Object
      {
         var _loc1_:Object = {};
         _loc1_.Position = {
            "x":this.Position.x,
            "y":this.Position.y
         };
         _loc1_.GlobalPoint = {
            "x":this.GlobalPoint.x,
            "y":this.GlobalPoint.y
         };
         _loc1_.DropVo = this.DropVo.cloneToObject();
         _loc1_.PlayerUID = this.PlayerUID;
         return _loc1_;
      }
   }
}

