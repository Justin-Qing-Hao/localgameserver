package modules.utils.prop
{
   public class ItemClass
   {
      
      public static const ITEM:int = 10;
      
      public static const EQUIP:int = 11;
      
      public static const FASHION:int = 12;
      
      public static const AMULET:int = 13;
      
      public static const TITLE:int = 14;
      
      public static const WING:int = 15;
      
      public static const FEATHER:int = 16;
      
      public static const PET:int = 17;
      
      public static const CARD_CBD:int = 18;
      
      public static const FAIRY:int = 19;
      
      public static const CARD_YW:int = 20;
      
      public static const RUNE:int = 21;
      
      public static const FFlags:int = 22;
      
      public static const HALO:int = 23;
      
      public static const PET_ELF:int = 24;
      
      public static const WING_FACADE:int = 25;
      
      public static const PET_LD_2:int = 26;
      
      public static const PET_LD_1:int = 27;
      
      public static const WEAPON_SPIRIT:int = 28;
      
      public static const EMOJI:int = 29;
      
      public function ItemClass()
      {
         super();
      }
      
      public static function isCardYw(param1:int) : Boolean
      {
         return String(param1).substr(0,2) == "20";
      }
   }
}

