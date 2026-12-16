package modules.cardFightRank
{
   import modules.BasicMediator;
   import modules.cardFightRank.model.CardFightRankProxy;
   import modules.cardFightRank.view.CardFightMediator;
   import modules.cardFightRank.view.CardRankMediator;
   
   public class CardFightRankMediator extends BasicMediator
   {
      
      private var viewer:CardFightRankModule;
      
      public function CardFightRankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CardFightRankModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new CardFightRankProxy());
         facade.registerMediator(new CardRankMediator("CARD_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CardFightMediator("CARD_FIGHT_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         if(!initData || !initData.localData || initData.localData.type == "0")
         {
            facade.sendNotification("OPEN_CARD_FIGHT");
         }
         else
         {
            facade.sendNotification("OPEN_CARD_RANK");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CardFightRankProxy");
         facade.removeMediator("CARD_FIGHT_MEDIATOR");
         facade.removeMediator("CARD_RANK_MEDIATOR");
      }
   }
}

