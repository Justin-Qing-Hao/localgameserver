package modules.collect.view
{
   import com.ywxgame.models.manager.CollectManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.collect.model.CollectProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CollectSelectPetMediator extends EventMediator
   {
      
      private var viewer:CollectSelectPetView = new CollectSelectPetView();
      
      private var proxy:CollectProxy;
      
      public function CollectSelectPetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CollectProxy") as CollectProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.collectStart(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.viewer.removeFromParent();
            facade.sendNotification("OPEN_CS_PROP");
         }
         else if(param1 == "btn_go")
         {
            if(viewer.entityId != null)
            {
               if(CollectManager.getIns().checkPet(viewer.entityId))
               {
                  viewer.alert(605);
               }
               else
               {
                  proxy.collectStart({
                     "collectId":viewer.collectId,
                     "entityId":viewer.entityId,
                     "gear":viewer.gear,
                     "pos":CollectProxy.selectPos
                  });
               }
            }
            else
            {
               viewer.alert(0,"请先选择一只宠物");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CS_PET","CLOSE_VIEW","SELECT_NEW","SELECT_OLD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_CS_PET":
               container.addChild(viewer);
               break;
            case "SELECT_NEW":
               container.addChild(viewer);
               viewer.setDataNew(param1.getBody());
               break;
            case "SELECT_OLD":
               container.addChild(viewer);
               viewer.setDataOld(param1.getBody());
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

