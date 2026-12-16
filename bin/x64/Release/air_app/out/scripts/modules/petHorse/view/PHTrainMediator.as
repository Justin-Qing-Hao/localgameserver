package modules.petHorse.view
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHTrainMediator extends PHAbagMediator
   {
      
      private var cancelButton:CancelButtonView;
      
      private var timeId:Number;
      
      private var isAuto:Boolean;
      
      public function PHTrainMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHTrainView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener(Const.CANCEL_BATCH,onCancel);
         cancelButton.changeSkin(viewer.getMovieClip("btnCancel"));
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         clearTimeout(timeId);
         isAuto = false;
         cancelButton.removeFromParent();
      }
      
      override protected function useItem() : void
      {
         this.isAuto = data.isMore;
         proxy.useItem(data,failCb);
      }
      
      private function failCb(param1:Object) : void
      {
         if(param1.code == 500)
         {
            onCancel();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_TRAIN_MEDIATOR");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Point = null;
         super.handleNotification(param1);
         var _loc3_:String = param1.getName();
         if("PET_UPDATE" === _loc3_)
         {
            if(this.isAuto)
            {
               timeId = setTimeout(this.useItem,400);
               _loc2_ = PHTrainView(viewer).getBtnPos(data.id);
               if(_loc2_)
               {
                  cancelButton.setPositionByObject(_loc2_);
               }
               GameData.stage.addChild(cancelButton);
            }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

