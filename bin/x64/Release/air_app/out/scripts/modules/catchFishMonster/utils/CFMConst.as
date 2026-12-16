package modules.catchFishMonster.utils
{
   public class CFMConst
   {
      
      public static const CFM_GAME:String = "CFM_GAME";
      
      public static const OPEN_CFM_GAME:String = "OPEN_CFM_GAME";
      
      public static const GAME_TRY:int = 0;
      
      public static const GAME_START:int = 1;
      
      public static var gameState:int = 0;
      
      public function CFMConst()
      {
         super();
      }
      
      public static function isGameStart() : Boolean
      {
         return gameState == 1;
      }
   }
}

