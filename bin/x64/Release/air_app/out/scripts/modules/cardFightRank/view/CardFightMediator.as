package modules.cardFightRank.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import modules.EventMediator;
   import modules.cardFightRank.model.CardFightRankProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CardFightMediator extends EventMediator
   {
      
      private var viewer:CardFightView = new CardFightView();
      
      private var proxy:CardFightRankProxy;
      
      private var fightData:Object;
      
      public function CardFightMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardFightRankProxy") as CardFightRankProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         fightData = param1.data;
         if(viewer.remainCount > 0)
         {
            fightData["type"] = 1;
         }
         else
         {
            fightData["type"] = 2;
         }
         goFight();
      }
      
      private function goFight() : void
      {
         var _loc1_:Boolean = BagModelManager.getIns().commonItems.hasEmptyNum >= 1;
         if(!_loc1_)
         {
            CreateComponent.createAutoWarnBar(Unify.tip(407,1));
            return;
         }
         facade.sendNotification("CLOSE_MODULE");
         CommandModelManager.goToCbwBattle(fightData);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btnFight")
         {
            proxy.getBattleByEntityId({"id":viewer.inputTextValue});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CARD_FIGHT","DATA_INIT_COMPLETE","GET_ONE_BATTLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_CARD_FIGHT":
               container.addChild(viewer);
               requestData();
               break;
            case "DATA_INIT_COMPLETE":
               viewer.visible = true;
               viewer.setData(param1.getBody());
               break;
            case "GET_ONE_BATTLE":
               _loc2_ = param1.getBody();
               fightData = _loc2_;
               fightData["type"] = 0;
               goFight();
         }
      }
      
      private function requestData() : void
      {
         viewer.visible = false;
         proxy.getRecommend({});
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

