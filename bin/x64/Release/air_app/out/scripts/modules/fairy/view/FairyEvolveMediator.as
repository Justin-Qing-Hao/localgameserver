package modules.fairy.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.fairy.model.FairyProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairyEvolveMediator extends EventMediator
   {
      
      private var viewer:FairyEvolveView = new FairyEvolveView();
      
      private var proxy:FairyProxy;
      
      public function FairyEvolveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FairyProxy") as FairyProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            proxy.evolve(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FAIRY_EVOLVE","CLOSE_VIEW","CLOSE_EVOLVE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
            case "CLOSE_EVOLVE":
               viewer.removeFromParent();
               break;
            case "OPEN_FAIRY_EVOLVE":
               container.addChild(viewer);
               setTimeout(viewer.setData,100,param1.getBody());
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

