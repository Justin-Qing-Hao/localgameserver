package viewers.component
{
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.GameData;
   
   public class Drag
   {
      
      private var _mc:Sprite;
      
      private var _mouseDown:Boolean;
      
      private var sx:Number;
      
      private var sy:Number;
      
      private var oy:Number;
      
      private var ox:Number;
      
      private var maxHeight:int;
      
      private var maxWidth:int;
      
      public function Drag(param1:Sprite, param2:int = 0, param3:int = 0)
      {
         super();
         this._mc = param1;
         param1.addEventListener("mouseDown",this.onMouseDown);
         GameData.stage.addEventListener("releaseOutside",this.onRelaseOutSide);
         this.maxWidth = param2 != 0 ? param2 : param1.width;
         this.maxHeight = param3 != 0 ? param3 : param1.height;
      }
      
      protected function onRelaseOutSide(param1:MouseEvent) : void
      {
         this.onMouseUp(null);
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         _mouseDown = true;
         ox = _mc.x;
         oy = _mc.y;
         sx = param1.stageX;
         sy = param1.stageY;
         GameData.stage.addEventListener("mouseMove",this.onMouseMove);
         GameData.stage.addEventListener("mouseUp",this.onMouseUp);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_mouseDown)
         {
            _loc3_ = ox + param1.stageX - sx;
            _loc2_ = oy + param1.stageY - sy;
            checkRange(_loc3_,_loc2_);
            EventManager.emit("onDragMoving",null);
         }
      }
      
      public function checkRange(param1:Number, param2:Number) : void
      {
         if(param1 > 0)
         {
            param1 = 0;
         }
         else if(param1 < -(this.maxWidth - 940))
         {
            param1 = -(this.maxWidth - 940);
         }
         if(param2 > 0)
         {
            param2 = 0;
         }
         else if(param2 < -(this.maxHeight - 590))
         {
            param2 = -(this.maxHeight - 590);
         }
         _mc.x = param1;
         _mc.y = param2;
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         _mouseDown = false;
         GameData.stage.removeEventListener("mouseUp",this.onMouseUp);
         GameData.stage.removeEventListener("mouseMove",this.onMouseMove);
         EventManager.emit("onDragEnd",[_mc.x,_mc.y]);
      }
      
      public function setX(param1:Number) : void
      {
         _mc.x = param1;
      }
      
      public function setMaxWidthAndHeight(param1:Number = NaN, param2:Number = NaN) : void
      {
         if(!isNaN(param1))
         {
            maxWidth = param1;
         }
         if(!isNaN(param2))
         {
            maxHeight = param2;
         }
      }
      
      public function destroy() : void
      {
         _mc.removeEventListener("mouseDown",this.onMouseDown);
         GameData.stage.removeEventListener("mouseMove",this.onMouseMove);
         GameData.stage.removeEventListener("mouseUp",this.onMouseUp);
         GameData.stage.removeEventListener("releaseOutside",this.onRelaseOutSide);
      }
   }
}

