package modules.utils.prop
{
   public class PropType
   {
      
      public static const PST_GEM_STONE:int = 1;
      
      public static const PST_XXX:int = 2;
      
      public static const STAR_MAZE:int = 3;
      
      public static const MONEY:int = 1000;
      
      public static const YAO_LIVE:int = 1001;
      
      public static const MATERIAL_WOOD:int = 1002;
      
      public static const MATERIAL_MINE:int = 1003;
      
      public static const MATERIAL_CLOTH:int = 10044;
      
      public static const STRONG_FOSSIL:int = 1005;
      
      public static const PROP_ADVANCE:int = 1006;
      
      public static const LUCKY_CHARM:int = 1007;
      
      public static const YAO_DAN:int = 1008;
      
      public static const YAO_RECOVER:int = 1009;
      
      public static const BUFF:int = 1050;
      
      public static const GREET_CARD:int = 1052;
      
      public static const SUMMON:int = 1010;
      
      public static const TRANSING:int = 1040;
      
      public static const SUMMON_MASTER:int = 1043;
      
      public static const FORMATION_PROP:int = 1045;
      
      public static const HALO_PROP:int = 1046;
      
      public static const WING_PROP:int = 1030;
      
      public static const SECRET_PROP:int = 1049;
      
      public static const NAME_SYNC:int = 1011;
      
      public static const YAO_SPIRIT:int = 1012;
      
      public static const YAO_REMOVE:int = 1013;
      
      public static const YAO_EXP:int = 1015;
      
      public static const PET_EGG:int = 1016;
      
      public static const PET_CATCH:int = 1017;
      
      public static const FASHION_COM:int = 1020;
      
      public static const FASHION_EXTENDS:int = 1021;
      
      public static const TIME_ENERGY:int = 1027;
      
      public static const GEM_HOLE:int = 1028;
      
      public static const SWEEP_ENERGY:int = 1037;
      
      public static const CHAPTER_ENERGY:int = 1054;
      
      public static const BAO_XIANG:int = 1099;
      
      public static const BAO_XIANG_SELECT:int = 1101;
      
      public static const BAO_EMOJI:int = 1102;
      
      public static const PET_RENAME:int = 1701;
      
      public static const PET_SWITCH:int = 1702;
      
      public static const PET_EVOLVE:int = 1703;
      
      public static const PET_SKILL:int = 1704;
      
      public static const PET_EXP:int = 1707;
      
      public static const PET_XG:int = 1708;
      
      public static const PET_TF:int = 1709;
      
      public static const PET_ZZ:int = 1710;
      
      public static const PET_PY:int = 1711;
      
      public static const PET_SEX:int = 1713;
      
      public static const PET_ELF_1:int = 1720;
      
      public static const PET_ELF_9:int = 1729;
      
      public static const CARD_YW:int = 2000;
      
      public static const CARD_EMOJI:int = 2100;
      
      public static const WEN_HAO:int = 9999;
      
      public static const XIAO_HAO_PING:int = 1014;
      
      public static const FIREWORK:int = 1031;
      
      public function PropType()
      {
         super();
      }
      
      public static function getText(param1:int) : String
      {
         switch(param1)
         {
            case 1005:
               return "强化石";
            case 1007:
               return "幸运符";
            case 1016:
               return "灵宠道具";
            case 3:
               return "幻境秘宝";
            default:
               if(isPetItemClass(param1))
               {
                  return "灵宠道具";
               }
               return "道具";
         }
      }
      
      public static function getItemClass(param1:int) : int
      {
         return int(String(param1).substr(0,2));
      }
      
      public static function isPetItemClass(param1:int) : Boolean
      {
         if(getItemClass(param1) == 17)
         {
            return true;
         }
         return false;
      }
      
      public static function isWingPropType(param1:int) : Boolean
      {
         return false;
      }
      
      public static function isOpenBox(param1:int) : Boolean
      {
         switch(param1)
         {
            case 1015:
            case 1099:
               break;
            default:
               return false;
         }
         return true;
      }
   }
}

