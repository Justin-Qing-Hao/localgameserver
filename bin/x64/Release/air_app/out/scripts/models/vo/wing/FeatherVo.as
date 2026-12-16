package models.vo.wing
{
   import models.vo.module.WashItemVo;
   
   public class FeatherVo extends WashItemVo
   {
      
      public var attributeNum:int;
      
      public var resolveNum:int;
      
      public var isResolve:int;
      
      public var soar:String;
      
      public var sprint:String;
      
      public var hpMax_VIP:String;
      
      public var mpMax_VIP:String;
      
      public var atk_VIP:String;
      
      public var phyDef_VIP:String;
      
      public var reHP_VIP:String;
      
      public var reMP_VIP:String;
      
      public var hit_VIP:String;
      
      public var dodge_VIP:String;
      
      public var critical_VIP:String;
      
      public var toughness_VIP:String;
      
      public var lucky_VIP:String;
      
      public var guardian_VIP:String;
      
      public function FeatherVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:FeatherVo = new FeatherVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

