package modules.fairy.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.fairy.model.FairyProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairyHaloMediator extends EventMediator
   {
      
      private var viewer:FairyHaloView = new FairyHaloView();
      
      private var proxy:FairyProxy;
      
      public function FairyHaloMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FairyProxy") as FairyProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         proxy.upgradeHalo(viewer.param);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FAIRY_HALO","UPDATE_SELECT","UPDATE_HALO","CLOSE_VIEW","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FAIRY_HALO":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_SELECT":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_HALO":
               viewer.update();
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateValue();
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

