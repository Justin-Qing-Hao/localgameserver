package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class EquipmentVo extends VoBasic
   {
      
      public var id:*;
      
      public var name:String;
      
      public var type:String;
      
      public var quality:int;
      
      public var part:String;
      
      public var roleConditions:int = 0;
      
      public var series:int;
      
      public var isReset:int;
      
      public var isAdvance:int;
      
      public var hole:String;
      
      public var holeLevMax:Number;
      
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
      
      public var makeId:int;
      
      public var describe:String = "";
      
      public var price:int;
      
      public var resourceId:int;
      
      public var equType:int;
      
      public var xMove:String;
      
      public var xMoveAdd:String;
      
      public var fatigueMax:String;
      
      public var fatigueMaxAdd:String;
      
      public var reFatigue:String;
      
      public var reFatigueAdd:String;
      
      public var skillId:Array;
      
      public var secondTip:int;
      
      public var fuseItemId:int;
      
      public var fuseItemNum:int;
      
      public var refineMax:int;
      
      public var lightResist:String;
      
      public var darkResist:String;
      
      public var waterResist:String;
      
      public var fireResist:String;
      
      public var woodResist:String;
      
      public var soilResist:String;
      
      public var windResist:String;
      
      public var rayResist:String;
      
      public var lightResistAdd:String;
      
      public var darkResistAdd:String;
      
      public var waterResistAdd:String;
      
      public var fireResistAdd:String;
      
      public var woodResistAdd:String;
      
      public var soilResistAdd:String;
      
      public var windResistAdd:String;
      
      public var rayResistAdd:String;
      
      public var bodySize:Number;
      
      public var buffSceneId:String;
      
      public var buffSceneIds:Array;
      
      public var replace:int;
      
      public var custom:Object;
      
      public var recastAttr:String;
      
      public var noShowSpirit:int = 1;
      
      public var equExtractId:int = 1;
      
      public var isShowHandbook:int = 1;
      
      public var handbookOrder:int = 1;
      
      public var isAutoPick:Boolean;
      
      public function EquipmentVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         buffSceneIds = [];
         if(buffSceneId && buffSceneId != "-1")
         {
            buffSceneIds = buffSceneId.split(";");
         }
      }
      
      public function get clone() : *
      {
         var _loc1_:EquipmentVo = new EquipmentVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

