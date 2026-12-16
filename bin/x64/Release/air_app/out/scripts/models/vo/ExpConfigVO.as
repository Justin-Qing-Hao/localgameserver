package models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class ExpConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var upgradeEXP:int;
      
      public var hitAttribute:Number;
      
      public var dodgeAttribute:Number;
      
      public var criticalMax:Number;
      
      public var toughnessMax:Number;
      
      public var luckyMax:Number;
      
      public var guardianMax:Number;
      
      public var atkMax:Number;
      
      public var chapterRoleEXP:Number;
      
      public var spacePoint:Number;
      
      public var item_101015002:Number;
      
      public var item_101015003:Number;
      
      public var item_101015004:Number;
      
      public function ExpConfigVO()
      {
         super();
      }
   }
}

