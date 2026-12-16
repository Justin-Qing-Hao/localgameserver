package modules.unionBoss.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.unionBoss.model.UnionBossProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnBossRankMediator extends EventMediator
   {
      
      private var viewer:UnBossRankView = new UnBossRankView();
      
      private var proxy:UnionBossProxy;
      
      public function UnBossRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("UnionBossProxy") as UnionBossProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.getRank(param1.data);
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
         return ["OPEN_RANK","scene.leagueHandler.getBossCopyRank"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK":
               container.addChild(viewer);
               break;
            case "scene.leagueHandler.getBossCopyRank":
               viewer.setData(param1.getBody());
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

