package modules.fairy.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.fairy.model.FairyProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairyTrainMediator extends EventMediator
   {
      
      private var viewer:FairyTrainView = new FairyTrainView();
      
      private var proxy:FairyProxy;
      
      private var nTime:Number = 0;
      
      private var nData:Object;
      
      public function FairyTrainMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FairyProxy") as FairyProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.dataType == -1)
         {
            proxy.trainRandom(param1.data);
         }
         else if(param1.dataType == -2)
         {
            nData = param1.data;
            if(param1.data.text == "取消")
            {
               trainRandom();
            }
            else
            {
               clearTimeout(nTime);
            }
         }
         else
         {
            proxy.trainFix(param1.data);
         }
      }
      
      protected function trainRandom() : void
      {
         if(!viewer.isTrainMax && viewer.hasProp)
         {
            proxy.trainRandom(nData);
            nTime = setTimeout(trainRandom,500);
            viewer.addCover(1);
         }
         else
         {
            viewer.setBtnRandom();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FAIRY_TRAIN","CLOSE_VIEW","UPDATE_SELECT","UPDATE_TRAIN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FAIRY_TRAIN":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_SELECT":
               viewer.setData(_loc2_);
               break;
            case "UPDATE_TRAIN":
               viewer.updateTrain(_loc2_);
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

