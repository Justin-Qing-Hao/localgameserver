package modules.gemResolve.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.gemResolve.model.GemResolveProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ResolveSecretItemMediator extends EventMediator
   {
      
      private var viewer:ResolveSecretItemView = new ResolveSecretItemView();
      
      private var proxy:GemResolveProxy;
      
      public function ResolveSecretItemMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as GemResolveProxy;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["RESOLVE_SECRETTEM_OPEN","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "RESOLVE_SECRETTEM_OPEN":
               container.addChild(viewer);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         if(param1 == "btn_submit")
         {
            _loc2_ = viewer.data;
            if(_loc2_ != null)
            {
               if(viewer.isResolve)
               {
                  proxy.resolveSerectItem(_loc2_);
               }
               else
               {
                  viewer.alert(610);
               }
            }
         }
         else if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_RESOLVE");
         }
         else if(param1 == "btnMax")
         {
            viewer.setMaxNumber();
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

