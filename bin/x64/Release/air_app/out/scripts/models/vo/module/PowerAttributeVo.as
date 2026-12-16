package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class PowerAttributeVo extends VoBasic
   {
      
      public var petHpMax:Number = 0.33;
      
      public var hpMax:Number;
      
      public var mpMax:Number;
      
      public var atk:Number;
      
      public var phyDef:Number;
      
      public var hit:Number;
      
      public var dodge:Number;
      
      public var critical:Number;
      
      public var toughness:Number;
      
      public var lucky:Number;
      
      public var guardian:Number;
      
      public var reHP:Number;
      
      public var reMP:Number;
      
      public var resistLevPower:Array;
      
      public var resistLevPowerIndex:Array;
      
      public function PowerAttributeVo()
      {
         super();
      }
   }
}

