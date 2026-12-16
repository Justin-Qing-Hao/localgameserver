package modules.petQualityUp.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petQualityUp.model.PetQualityUpProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UpRecommendMediator extends EventMediator
   {
      
      private var viewer:UpRecommendView = new UpRecommendView();
      
      private var proxy:PetQualityUpProxy;
      
      public function UpRecommendMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetQualityUpProxy") as PetQualityUpProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         switch(e.dataType)
         {
            case 0:
               if(viewer.itemIsEnough)
               {
                  viewer.againSure(382).backFunction = (function():*
                  {
                     var back:Function;
                     return back = function():void
                     {
                        proxy.apply(e.data);
                     };
                  })();
               }
               break;
            case 1:
               proxy.unApply(e.data);
               break;
            case 2:
               proxy.getPet(e.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UP_RECOMMEND","UPRE_UPDATE_PET","LIST_UPDATE_PET","UPDATE_UPDOWN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UP_RECOMMEND":
               container.addChild(viewer);
               proxy.getApplyInfo({});
               break;
            case "UPRE_UPDATE_PET":
               viewer.showRecommand(param1.getBody());
               break;
            case "LIST_UPDATE_PET":
               viewer.startUpdate(param1.getBody());
               break;
            case "UPDATE_UPDOWN":
               viewer.updateUpdown(param1.getBody());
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

