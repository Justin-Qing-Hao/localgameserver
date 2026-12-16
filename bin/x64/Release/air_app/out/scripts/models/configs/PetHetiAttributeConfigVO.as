package models.configs
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetHetiAttributeConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var hp:Number;
      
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
      
      public function PetHetiAttributeConfigVO()
      {
         super();
      }
   }
}

