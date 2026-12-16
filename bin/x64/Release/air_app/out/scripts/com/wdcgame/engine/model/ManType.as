package com.wdcgame.engine.model
{
   public class ManType
   {
      
      public static const ROLE:String = "role";
      
      public static const NPC:String = "npc";
      
      public static const MONSTER:String = "monster";
      
      public static const ITEM:String = "item";
      
      public static const BATTLE_ENTRY:int = 1100;
      
      public static const HIDE_BATTLE_ENTRY:int = 1099;
      
      public static const NPC_IDLE:int = 1;
      
      public static const PET:String = "pet";
      
      public static const HORSE:String = "horse";
      
      public static const SKILL:String = "skill";
      
      public static const CARRIER:String = "carrier";
      
      public function ManType()
      {
         super();
      }
      
      public static function isMan(param1:String) : Boolean
      {
         return param1 == "role" || param1 == "monster";
      }
   }
}

