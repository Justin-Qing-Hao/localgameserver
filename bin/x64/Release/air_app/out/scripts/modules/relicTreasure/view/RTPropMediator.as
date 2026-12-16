package modules.relicTreasure.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTPropMediator extends EventMediator
   {
      
      private var viewer:RTPropView = new RTPropView();
      
      private var proxy:RelicTreasureProxy;
      
      public function RTPropMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RelicTreasureProxy") as RelicTreasureProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(RelicTreasureProxy.isCanStart(viewer.vo))
         {
            proxy.beginRelic({"id":viewer.vo.id});
            viewer.addCover(2);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RT_PROP","UPDATE_EVENT","UPDATE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_EVENT":
               if(viewer.parent)
               {
                  viewer.updateEvent(param1.getBody());
                  proxy.endRelic({"win":1});
               }
               break;
            case "OPEN_RT_PROP":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

