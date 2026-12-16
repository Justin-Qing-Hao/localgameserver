package com.wdcgame.engine.core
{
   import flash.display.Stage;
   
   public class GameData
   {
      
      public static const SEPARATE:String = ";";
      
      public static var NAME:String = "name";
      
      public static var FPS:int = 30;
      
      public static var STAGE_WIDTH:int = 640;
      
      public static var STAGE_HEIGHT:int = 480;
      
      public static var stage:Stage;
      
      public static var DEVELOP:Boolean = false;
      
      public static var QUICK:Boolean = false;
      
      public function GameData()
      {
         super();
      }
   }
}

