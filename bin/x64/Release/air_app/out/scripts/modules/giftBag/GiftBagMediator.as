package modules.giftBag
{
   import modules.BasicMediator;
   import modules.giftBag.model.GiftBagProxy;
   import modules.giftBag.view.DuanWuGiftMediator;
   import modules.giftBag.view.HelpFightMediator;
   import modules.giftBag.view.SchoolOpenMediator;
   import modules.giftBag.view.SpringGiftMediator;
   import modules.giftBag.view.XiaoFeiDeYuanBaoMediator;
   import modules.giftBag.view.ZmYear10Mediator;
   
   public class GiftBagMediator extends BasicMediator
   {
      
      private var viewer:GiftBagModule;
      
      public function GiftBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GiftBagModule;
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         facade.sendNotification(initData.localData);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GiftBagProxy());
         facade.registerMediator(new SchoolOpenMediator("SCHOOL_OPEN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SpringGiftMediator("SPRING_GIFT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new DuanWuGiftMediator("DUANWU_GIFT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HelpFightMediator("HELP_FIGHT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ZmYear10Mediator("ZM_YEAR10_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new XiaoFeiDeYuanBaoMediator("XHDYB_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("GiftBagProxy");
         facade.removeMediator("SCHOOL_OPEN_MEDIATOR");
         facade.removeMediator("SPRING_GIFT_MEDIATOR");
         facade.removeMediator("DUANWU_GIFT_MEDIATOR");
         facade.removeMediator("ZM5YEAR3_MEDIATOR");
         facade.removeMediator("HELP_FIGHT_MEDIATOR");
         facade.removeMediator("ZM_YEAR10_MEDIATOR");
         facade.removeMediator("XHDYB_MEDIATOR");
      }
   }
}

