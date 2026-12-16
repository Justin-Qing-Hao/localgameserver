package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MagicweaponVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var isMagicweapon:int;
      
      public var quality:int;
      
      public var hpMax:String;
      
      public var mpMax:String;
      
      public var atk:String;
      
      public var phyDef:String;
      
      public var magRes:String;
      
      public var reduceMagDef:String;
      
      public var hit:String;
      
      public var dodge:String;
      
      public var critical:String;
      
      public var toughness:String;
      
      public var lucky:String;
      
      public var guardian:String;
      
      public var reHP:String;
      
      public var reMP:String;
      
      public var hpMaxAdd:String;
      
      public var mpMaxAdd:String;
      
      public var atkAdd:String;
      
      public var phyDefAdd:String;
      
      public var magResAdd:String;
      
      public var reduceMagDefAdd:String;
      
      public var hitAdd:String;
      
      public var dodgeAdd:String;
      
      public var criticalAdd:String;
      
      public var toughnessAdd:String;
      
      public var luckyAdd:String;
      
      public var guardianAdd:String;
      
      public var reHPAdd:String;
      
      public var reMPAdd:String;
      
      public var growthRate:String;
      
      public var fiveElements:String;
      
      public var effect1:int;
      
      public var effect2:int;
      
      public var effect3:int;
      
      public var effect4:int;
      
      public var effect5:int;
      
      public var passivitySkill:Array;
      
      public var passivitySkillOpen:Array;
      
      public var describe:String;
      
      public var price:int;
      
      public var resourceId:int;
      
      public var part:String;
      
      public var classType:String;
      
      public var xMove:String;
      
      public var fatigueMax:String;
      
      public var reFatigue:String;
      
      public var series:int;
      
      public var order:int;
      
      public var showOrder:int;
      
      public var dungeonId:int;
      
      public var showItemId:int;
      
      public var isAdvance:int;
      
      public var toAttackUseRolePos:int;
      
      public var originalId:int;
      
      public var hole:int;
      
      public var isMagSR:int;
      
      public var isShowHandbook:int;
      
      public var handbookOrder:int;
      
      public function MagicweaponVo()
      {
         super();
      }
      
      public function get clone() : MagicweaponVo
      {
         var _loc1_:MagicweaponVo = new MagicweaponVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

