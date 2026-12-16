package controllers.item
{
   import com.ywxgame.controller.BasicCommand;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.utils.MaterialManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArrowNextCmd extends BasicCommand
   {
      
      public function ArrowNextCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_ARROW_NEXT";
         var _loc3_:Object = param1.getBody();
         var _loc4_:Sprite = _loc3_.parent;
         var _loc2_:MovieClip = MaterialManager.getIns().getMovieClip("arrow_next");
         _loc4_.addChild(_loc2_);
         _loc2_.rotation = _loc3_.rotation || 0;
         _loc2_.x = _loc3_.x || 0;
         _loc2_.y = _loc3_.y || 0;
      }
   }
}

