package modules.abasicGame
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BasicMinRankMediator extends EventMediator
   {
      
      protected var viewer:BasicMinRankView;
      
      protected var proxy:BMProxy;
      
      public function BasicMinRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("BMProxy") as BMProxy;
         viewer.newAddEventListener("change",onRank);
      }
      
      override protected function initView() : void
      {
         viewer = new BasicMinRankView();
      }
      
      private function onRank(param1:MoonEvent) : void
      {
         proxy.rank(param1.data);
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
         return ["OPEN_MIN_RANK","SHOW_MY_RANK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MIN_RANK":
               if(viewer.parent == null)
               {
                  container.addChild(viewer);
                  proxy.myRank({});
               }
               viewer.setData(param1.getBody());
               break;
            case "SHOW_MY_RANK":
               viewer.myRank(param1.getBody());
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

