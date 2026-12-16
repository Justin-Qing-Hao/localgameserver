package models.vo.module
{
   import models.vo.wing.FeatherVo;
   
   public class FormationFlagVo extends FeatherVo
   {
      
      public var pos:Number;
      
      public var partName:String;
      
      public var partType:String;
      
      public var attributes:Number;
      
      public var isSureResolve:Number;
      
      public var itemWashNumLock:Array;
      
      public function FormationFlagVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:FormationFlagVo = new FormationFlagVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

