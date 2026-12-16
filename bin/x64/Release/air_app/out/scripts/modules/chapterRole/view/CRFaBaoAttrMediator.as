package modules.chapterRole.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRFaBaoAttrMediator extends EventMediator
   {
      
      private var viewer:CRFaBaoAttrView = new CRFaBaoAttrView();
      
      private var proxy:CRoleProxy;
      
      public function CRFaBaoAttrMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         switch(param1.dataType)
         {
            case 1:
               proxy.upgardeFabao(param1.data);
               break;
            case 2:
               proxy.activeTalent(param1.data);
               break;
            case 3:
               proxy.upgardeTalent(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
            facade.sendNotification("UPDATE_RED");
         }
         else if(btnName == "btnReset")
         {
            proxy.againSure(1047).backFunction = function():void
            {
               proxy.faoBaoReset({});
            };
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CR_FB_ATTR","UPDATE_FB","CLOSE_FB_ATTR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CR_FB_ATTR":
               container.addChild(viewer);
               viewer.addAndUpdate();
               break;
            case "UPDATE_FB":
               viewer.parent && viewer.update();
               break;
            case "CLOSE_FB_ATTR":
               viewer.removeFromParent();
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

