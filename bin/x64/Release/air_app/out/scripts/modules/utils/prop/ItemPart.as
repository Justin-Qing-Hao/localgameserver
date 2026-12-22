package modules.utils.prop
{
   import modules.utils.Unify;
   
   public class ItemPart
   {
      public static const core:String = "core";
      public static function isRoleEquip2ByPart(part:String) : Boolean
      {
         return ["armor_1","helmet_1","weapon_1","ornament_1"].indexOf(part) >= 0;
      }
      
      public static const WEAPON:String = "weapon";
      
      public static const HELMET:String = "helmet";
      
      public static const ARMOR:String = "armor";
      
      public static const AMULET:String = "amulet";
      
      public static const TITLE:String = "title";
      
      public static const ORNAMENT:String = "ornament";
      
      public static const WING:String = "wing";
      
      public static const FAIRY:String = "fairy";
      
      public static const SUIT:String = "suit";
      
      public static const F_WEAPON:String = "fashionWeapon";
      
      public static const F_ARMOR:String = "fashionArmor";
      
      public static const F_HELMET:String = "fashionHelmet";
      
      public static const F_ORNAMENT:String = "fashionOrnament";
      
      public static const ARMET:String = "armet";
      
      public static const ARMOUR:String = "armour";
      
      public static const GLOVE:String = "glove";
      
      public static const CALIGA:String = "caliga";
      
      public static const FEATHER:String = "feather";
      
      public static const RUNE:String = "rune";
      
      public static const HALO:String = "halo";
      
      public static const formationFlag:String = "formationFlags";
      
      public static const petElf:String = "petElf";
      
      public static const weaponSpirit:String = "weaponSpirit";
      
      public static const PET:String = "pet";
      
      public static const wardRobeWeapon:String = "wardRobeWeapon";
      
      public static const wardRobeArmor:String = "wardRobeArmor";
      
      public static const wardRobeHelmet:String = "wardRobeHelmet";
      
      public static const wardRobeWing:String = "wardRobeWing";
      
      public static const wardRobeTitle:String = "wardRobeTitle";
      
      public function ItemPart()
      {
         super();
      }
      
      public static function getPartName(param1:String) : String
      {
         if(isRoleEquip2ByPart(param1)) param1 = param1.split("_")[0];
         switch(param1)
         {
            case "weapon":
               return "武器";
            case "armor":
               return "防具";
            case "amulet":
               return "法宝";
            case "ornament":
               return "饰品";
            case "wing":
               return "翅膀";
            case "fairy":
               return "幻兽";
            case "fashionWeapon":
               return "幻兵";
            case "fashionArmor":
               return "幻衣";
            case "fashionHelmet":
               return "幻饰";
            case "suit":
               return "时装";
            case "title":
               return "称号";
            case "feather":
               return "羽毛";
            case "armet":
               return "护盔";
            case "armour":
               return "护甲";
            case "glove":
               return "爪套";
            case "caliga":
               return "蹄甲";
            case "helmet":
               return "头盔";
            case "rune":
               return "灵符";
            case "formationFlags":
               return "阵旗";
            case "petElf":
               return "真灵";
            default:
               return "职业";
         }
      }
      
      public static function getRoleName(param1:int) : String
      {
         var _loc2_:int = 0;
         if(param1 == 0)
         {
            return "通用";
         }
         if(param1 == 11)
         {
            return "灵宠";
         }
         _loc2_ = 2000 + param1;
         return Unify.getRoleNameByIdNum(_loc2_,2);
      }
      
      public static function getUnionDecorate(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "壁纸";
            case 1:
               return "柱子";
            case 2:
               return "地毯";
            case 3:
               return "灯笼";
            case 4:
               return "屏风";
            case 5:
               return "宝座";
            case 6:
               return "椅子";
            case 7:
               return "长案";
            case 8:
               return "墙面";
            case 9:
               return "兵器架";
            case 10:
               return "盆栽";
            default:
               return "";
         }
      }
      
      public static function isRoleEquipByPart(param1:String) : Boolean
      {
         switch(param1)
         {
            case "weapon":
               return true;
            case "armor":
               return true;
            case "helmet":
               return true;
            case "ornament":
               return true;
            default:
               return false;
         }
      }
      
      public static function isRoleFashionByPart(param1:String) : Boolean
      {
         switch(param1)
         {
            case "fashionWeapon":
               return true;
            case "fashionArmor":
               return true;
            case "fashionHelmet":
               return true;
            default:
               return false;
         }
      }
   }
}

