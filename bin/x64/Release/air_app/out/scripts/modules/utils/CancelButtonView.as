package modules.utils
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.constants.Const;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class CancelButtonView extends BasicView
   {
      
      private var btn:McButton;
      
      private var position:Point;
      
      public function CancelButtonView(param1:Number = 0, param2:Number = 0)
      {
         this.position = new Point(param1,param2);
         super();
      }
      
      override protected function initialization() : void
      {
         cover = new Sprite();
         cover.graphics.beginFill(0,0);
         cover.graphics.drawRect(0,0,1000,1000);
         this.addChild(cover);
         var _loc1_:MovieClip = MaterialManager.getIns().getMovieClip("warn_button_cancel");
         _loc1_.x = position.x;
         _loc1_.y = position.y;
         btn = new McButton();
         btn.buttonmc = _loc1_;
         this.addChild(_loc1_);
         addMcBtnEvent(btn);
      }
      
      public function changeSkin(param1:MovieClip) : void
      {
         if(btn.buttonmc && btn.buttonmc.parent)
         {
            btn.buttonmc.parent.removeChild(btn.buttonmc);
            removeMcBtnEvent(btn);
            btn.buttonmc = param1;
            btn.buttonmc.x = position.x;
            btn.buttonmc.y = position.y;
            this.addChild(btn.buttonmc);
            addMcBtnEvent(btn);
         }
      }
      
      public function setPositionByObject(param1:Object) : void
      {
         if(btn)
         {
            btn.buttonmc.x = param1.x;
            btn.buttonmc.y = param1.y;
         }
      }
      
      public function setPosition(param1:Point) : void
      {
         this.position = param1;
         if(btn)
         {
            btn.buttonmc.x = param1.x;
            btn.buttonmc.y = param1.y;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent(Const.CANCEL_BATCH);
      }
      
      override public function dispose() : void
      {
         if(btn)
         {
            removeMcBtnEvent(btn);
            btn = null;
            position = null;
         }
         super.dispose();
      }
   }
}

