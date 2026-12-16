package modules.footBall.utils
{
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   
   public class DirectionKeyControl
   {
      
      public static const UP:String = "up";
      
      public static const LEFT:String = "left";
      
      public static const DOWN:String = "down";
      
      public static const RIGHT:String = "right";
      
      public static const LEFT_UP:String = "leftup";
      
      public static const RIGHT_UP:String = "rightup";
      
      public static const LEFT_DOWN:String = "leftdown";
      
      public static const RIGHT_DOWN:String = "rightdown";
      
      public var backFunction:Function;
      
      public const INDEX_UP:int = 0;
      
      public const INDEX_LEFT:int = 1;
      
      public const INDEX_DOWN:int = 2;
      
      public const INDEX_RIGHT:int = 3;
      
      public const INDEX_KEY_J:int = 4;
      
      public const INDEX_KEY_K:int = 5;
      
      public var isUp:Boolean;
      
      public var isDown:Boolean;
      
      public var isLeft:Boolean;
      
      public var isRight:Boolean;
      
      public var isKeyJ:Boolean;
      
      public var isKeyK:Boolean;
      
      private var keys:Array = new Array(0,0,0,0,0,0);
      
      private var _stage:Stage;
      
      public function DirectionKeyControl(param1:Stage)
      {
         super();
         _stage = param1;
         _stage.addEventListener("keyDown",onKeyDown);
         _stage.addEventListener("keyUp",onKeyUp);
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         if(_loc2_ == 87 || _loc2_ == 38)
         {
            keys[0] = 0;
            isUp = false;
         }
         if(_loc2_ == 65 || _loc2_ == 37)
         {
            keys[1] = 0;
            isLeft = false;
         }
         if(_loc2_ == 83 || _loc2_ == 40)
         {
            keys[2] = 0;
            isDown = false;
         }
         if(_loc2_ == 68 || _loc2_ == 39)
         {
            keys[3] = 0;
            isRight = false;
         }
         if(_loc2_ == 74)
         {
            keys[4] = 0;
            isKeyJ = false;
         }
         if(_loc2_ == 75)
         {
            keys[5] = 0;
            isKeyK = false;
         }
         resultHandler();
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         if(_loc2_ == 87 || _loc2_ == 38)
         {
            keys[0] = 1;
            isUp = true;
         }
         if(_loc2_ == 65 || _loc2_ == 37)
         {
            keys[1] = 1;
            isLeft = true;
         }
         if(_loc2_ == 83 || _loc2_ == 40)
         {
            keys[2] = 1;
            isDown = true;
         }
         if(_loc2_ == 68 || _loc2_ == 39)
         {
            keys[3] = 1;
            isRight = true;
         }
         if(_loc2_ == 74)
         {
            keys[4] = 1;
            isKeyJ = true;
         }
         if(_loc2_ == 75)
         {
            keys[5] = 1;
            isKeyK = true;
         }
         resultHandler();
      }
      
      protected function resultHandler() : void
      {
         if(backFunction != null)
         {
            if(keys[1] == 1 && keys[0] == 1)
            {
               backFunction("leftup");
            }
            else if(keys[3] == 1 && keys[0] == 1)
            {
               backFunction("rightup");
            }
            else if(keys[1] == 1 && keys[2] == 1)
            {
               backFunction("leftdown");
            }
            else if(keys[3] == 1 && keys[2] == 1)
            {
               backFunction("rightdown");
            }
            else if(keys[0] == 1)
            {
               backFunction("up");
            }
            else if(keys[1] == 1)
            {
               backFunction("left");
            }
            else if(keys[2] == 1)
            {
               backFunction("down");
            }
            else if(keys[3] == 1)
            {
               backFunction("right");
            }
         }
      }
      
      public function get key() : String
      {
         if(keys[1] == 1 && keys[0] == 1)
         {
            return "leftup";
         }
         if(keys[3] == 1 && keys[0] == 1)
         {
            return "rightup";
         }
         if(keys[1] == 1 && keys[2] == 1)
         {
            return "leftdown";
         }
         if(keys[3] == 1 && keys[2] == 1)
         {
            return "rightdown";
         }
         if(keys[0] == 1)
         {
            return "up";
         }
         if(keys[1] == 1)
         {
            return "left";
         }
         if(keys[2] == 1)
         {
            return "down";
         }
         if(keys[3] == 1)
         {
            return "right";
         }
         return "";
      }
      
      public function getKeys() : Array
      {
         return keys;
      }
      
      public function dispose() : void
      {
         _stage.removeEventListener("keyDown",onKeyDown);
         _stage.removeEventListener("keyUp",onKeyUp);
      }
   }
}

