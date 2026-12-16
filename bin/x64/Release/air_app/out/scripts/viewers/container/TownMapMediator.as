package viewers.container
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.frame.MediatorBase;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.MovieClipButton;
   
   public class TownMapMediator extends MediatorBase
   {
      
      public static const NAME:String = "TownMapMediator";
      
      public static const isUseCache:Boolean = true;
      
      private var _arrow:MovieClip;
      
      private var _currBound:Point = new Point();
      
      public function TownMapMediator(param1:Object = null)
      {
         super("TownMapMediator",param1);
      }
      
      private function get viewer() : TownMap
      {
         return viewComponent as TownMap;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(viewer.btns)
         {
            onC(null);
         }
         else
         {
            viewer.addEventListener("complete",onC);
         }
      }
      
      protected function onC(param1:Event) : void
      {
         viewer.refresh();
         updateTown();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_GO_GAME_MENU","nfGoToTown","nfUpdateTownRecord"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "NF_GO_GAME_MENU":
               facade.removeMediator("TownMapMediator");
               break;
            case "nfGoToTown":
               updateTown();
               break;
            case "nfUpdateTownRecord":
               updateTown();
         }
      }
      
      private function updateTown() : void
      {
         var _loc7_:int = 0;
         var _loc3_:LevelRecordVO = null;
         var _loc4_:LevelConfigVO = null;
         var _loc1_:Boolean = false;
         var _loc5_:Rectangle = null;
         var _loc2_:Vector.<MovieClipButton> = viewer.btns;
         var _loc6_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            if(viewer.townParam.IsWorld())
            {
               _loc2_[_loc7_].setState(2);
            }
            else
            {
               _loc2_[_loc7_].enabled(false);
               _loc3_ = LevelModelManager.getIns().getRecordById(_loc2_[_loc7_].getBattleID());
               _loc4_ = LevelModelManager.getIns().getLevelByID(_loc2_[_loc7_].getBattleID());
               _loc2_[_loc7_].setState(0);
               if(_loc4_)
               {
                  _loc1_ = UserModelManager.getIns().getCanEnterLevel(_loc4_,true);
                  if(_loc1_)
                  {
                     if(!_loc3_ || _loc3_.passNum == 0)
                     {
                        _loc2_[_loc7_].setState(1);
                     }
                     else if(_loc3_ && _loc3_.passNum > 0)
                     {
                        _loc2_[_loc7_].setState(2);
                     }
                     if(_loc4_.id > _loc6_)
                     {
                        _loc6_ = _loc4_.id;
                     }
                     viewer.road.gotoAndStop("s" + _loc6_);
                     _loc2_[_loc7_].enabled(true);
                     if(viewer.drag)
                     {
                        _loc5_ = _loc2_[_loc7_].display.getBounds(_loc2_[_loc7_].display.parent);
                        _currBound.x = Math.max(_loc5_.bottomRight.x,_currBound.x);
                        _currBound.y = Math.max(_loc5_.bottomRight.y,_currBound.y);
                     }
                  }
               }
            }
            _loc7_++;
         }
         if(_currBound.x > 940)
         {
            viewer.drag.setX(-(_currBound.x - 940));
         }
      }
      
      override public function onRemove() : void
      {
         this.getViewComponent().visible = false;
      }
   }
}

