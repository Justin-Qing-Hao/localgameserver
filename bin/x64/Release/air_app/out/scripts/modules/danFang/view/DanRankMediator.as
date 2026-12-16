package modules.danFang.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.danFang.model.DanFangProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DanRankMediator extends EventMediator
   {
      
      private var viewer:DanRankView = new DanRankView();
      
      private var proxy:DanFangProxy;
      
      public function DanRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DanFangProxy") as DanFangProxy;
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
         return ["OPEN_RANK","UPDATE_RANK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK":
               proxy.getRank({});
               break;
            case "UPDATE_RANK":
               container.addChild(viewer);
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

