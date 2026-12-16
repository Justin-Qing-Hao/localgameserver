package modules.cardFightRank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cardFightRank.model.CardFightRankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CardRankMediator extends EventMediator
   {
      
      private var viewer:CardRankView = new CardRankView();
      
      private var proxy:CardFightRankProxy;
      
      public function CardRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardFightRankProxy") as CardFightRankProxy;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onSendMessage);
         requestRankMy();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            requestRankList(param1.data);
         }
         else
         {
            proxy.getBattleByRankId(param1.data);
         }
      }
      
      private function requestRankMy() : void
      {
         proxy.getRankMy({});
      }
      
      private function requestRankList(param1:Object) : void
      {
         proxy.getRankList(param1);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CARD_RANK","UPDATE_RANK","UPDATE_MY_RANK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CARD_RANK":
               container.addChild(viewer);
               break;
            case "UPDATE_RANK":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
               break;
            case "UPDATE_MY_RANK":
               if(viewer.parent)
               {
                  viewer.setMyData(param1.getBody());
               }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

