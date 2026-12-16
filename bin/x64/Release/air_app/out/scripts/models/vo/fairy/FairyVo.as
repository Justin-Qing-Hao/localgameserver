package models.vo.fairy
{
   import models.vo.module.EquipmentVo;
   
   public class FairyVo extends EquipmentVo
   {
      
      public var skills:String;
      
      public var originalId:Number;
      
      public var haloSkill:String;
      
      public var step:int;
      
      public var followOffset:Array;
      
      public var walkSpeed:int;
      
      public var addSpeedDist:int;
      
      public var classType:int;
      
      public var addOtherMid:Array;
      
      public var summonHideMySelf:int = 0;
      
      public function FairyVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:FairyVo = new FairyVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

