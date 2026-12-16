package models.vo.wing
{
   import models.vo.module.EquipmentVo;
   
   public class WingVo extends EquipmentVo
   {
      
      public var facadeId:Vector.<Number>;
      
      public var wingFacade:int;
      
      public var taskId:int;
      
      public var attributeT:String;
      
      public var attributeV:int;
      
      public var level:int;
      
      public var originalWingId:int;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var originalWingSkillId:Number;
      
      public function WingVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:WingVo = new WingVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

