package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetElfAttVo extends VoBasic
   {
      
      public var reHP:String;
      
      public var atkAdd:Number;
      
      public var guardianAdd:Number;
      
      public var luckyAdd:Number;
      
      public var phyDef:String;
      
      public var hpMax:String;
      
      public var tips4:String;
      
      public var name:String;
      
      public var atk:String;
      
      public var guardian:String;
      
      public var toughnessAdd:Number;
      
      public var hpMaxAdd:Number;
      
      public var critical:String;
      
      public var dodgeAdd:Number;
      
      public var criticalAdd:Number;
      
      public var id:Number;
      
      public var toughness:String;
      
      public var hitAdd:Number;
      
      public var hit:String;
      
      public var tips:String;
      
      public var tips5:String;
      
      public var reHPAdd:Number;
      
      public var dodge:String;
      
      public var phyDefAdd:Number;
      
      public var tips1:String;
      
      public var lucky:String;
      
      public var tips3:String;
      
      public function PetElfAttVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         hpMax = hpMax.split(";")[0];
         atk = atk.split(";")[0];
         phyDef = phyDef.split(";")[0];
         reHP = reHP.split(";")[0];
         hit = hit.split(";")[0];
         dodge = dodge.split(";")[0];
         critical = critical.split(";")[0];
         toughness = toughness.split(";")[0];
         lucky = lucky.split(";")[0];
         guardian = guardian.split(";")[0];
      }
   }
}

