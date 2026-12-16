package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.filters.ColorMatrixFilter;
   import flash.utils.setTimeout;
   import org.moon.basic.BasicContent;
   
   public class BasicSprite extends BasicContent
   {
      
      public function BasicSprite()
      {
         super();
      }
      
      public function imageIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ColorMatrixFilter = null;
         if(param2 == false)
         {
            param1.filters.length = 0;
            param1.filters = null;
         }
         else
         {
            _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc4_ = new ColorMatrixFilter(_loc3_);
            param1.filters = [_loc4_];
         }
      }
      
      public function buttonIsGray(param1:SimpleButton, param2:Boolean) : void
      {
         imageIsGray(param1,param2);
         param1.mouseEnabled = !param2;
      }
      
      public function buttonChangeGrayTime(param1:SimpleButton, param2:int = 2000) : void
      {
         var btn:SimpleButton = param1;
         var time:int = param2;
         buttonIsGray(btn,true);
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               if(btn)
               {
                  buttonIsGray(btn,false);
               }
            };
         })(),time);
      }
      
      public function setNoMouseEvent(param1:Object) : void
      {
         param1.mouseChildren = false;
         param1.buttonMode = false;
         param1.mouseEnabled = false;
      }
      
      public function setXY(param1:Number, param2:Number) : void
      {
         this.x = param1;
         this.y = param2;
      }
   }
}

