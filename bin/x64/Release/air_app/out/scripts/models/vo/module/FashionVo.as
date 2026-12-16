package models.vo.module
{
   public class FashionVo extends EquipmentVo
   {
      
      public var fashionSuitId:int;
      
      public var renewTime:String;
      
      public var renewTicket:String;
      
      public var usefulLife:int;
      
      public var isRenew:int;
      
      public var fashionGrade:String;
      
      public var fashionMaxLev:int;
      
      public var nextFashionId:int;
      
      public var originalFashionId:int;
      
      public var fashionExp:int;
      
      public var resolveItemId:int;
      
      public var resolveRatio:int;
      
      public function FashionVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:FashionVo = new FashionVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      public function getGradeName() : String
      {
         var _loc2_:Array = ["中级","高级","至尊","至圣"];
         var _loc1_:int = int(fashionGrade.split("grade")[1]) - 1;
         return _loc2_[_loc1_];
      }
   }
}

