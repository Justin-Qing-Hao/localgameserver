package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WeaponSpiritVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var type:Number;
      
      public var originalId:Number;
      
      public var series:Number;
      
      public var roleConditions:Number;
      
      public var part:String;
      
      public var lv:Number;
      
      public var openType:String;
      
      public var openSubType:String;
      
      public var openCount:String;
      
      private var nextStage:Number = 0;

      public function get nextId() : Number
      {
         if(nextStage > 0)
         {
            return nextStage;
         }
         if(series > 0 && lv > 0)
         {
            var stages:Array = ItemVoManager.getIns().getConfigVosByKey("WeaponSpirit");
            for each(var stage:WeaponSpiritVo in stages)
            {
               if(stage.series == series && stage.lv == lv + 1)
               {
                  return stage.id;
               }
            }
         }
         return 0;
      }

      public function set nextId(value:Number) : void
      {
         nextStage = value == 536870911 ? 0 : value;
      }
      
      public var quality:Number;
      
      public var isBuff:Number;
      
      public var buffSceneId:Number;
      
      public var skillId:Number;
      
      public var resourceId:Number;
      
      public var replace:Number;
      
      public var hpMax:Number;
      
      public var mpMax:Number;
      
      public var atk:Number;
      
      public var phyDef:Number;
      
      public var reHP:Number;
      
      public var reMP:Number;
      
      public var hit:Number;
      
      public var dodge:Number;
      
      public var critical:Number;
      
      public var toughness:Number;
      
      public var lucky:Number;
      
      public var guardian:Number;
      
      public var showSwf:String;
      
      public var followOffset:Array;
      
      public var classType:int;
      
      public var skills:Object;
      
      public var initCds:Object;
      
      public var walkSpeed:Number;
      
      public function WeaponSpiritVo()
      {
         super();
      }
   }
}

