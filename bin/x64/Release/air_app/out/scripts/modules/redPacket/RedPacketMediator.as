package modules.redPacket
{
   import modules.BasicMediator;
   import modules.redPacket.model.RedPacketProxy;
   import modules.redPacket.view.JinQiuMediator;
   import modules.redPacket.view.KaiHuLuMediator;
   import modules.redPacket.view.RedPacBatchMediator;
   import modules.redPacket.view.RedPacLogMediator;
   import modules.redPacket.view.RedPacOpenMediator;
   
   public class RedPacketMediator extends BasicMediator
   {
      
      private var viewer:RedPacketModule;
      
      private var proxy:RedPacketProxy;
      
      private var param:Object;
      
      public function RedPacketMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RedPacketModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new RedPacketProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new RedPacLogMediator("RED_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RedPacOpenMediator("RED_OPEN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new KaiHuLuMediator("KAI_HULU_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new JinQiuMediator("JIN_QIU_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RedPacBatchMediator("BATCH_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(!param1.localData)
         {
            facade.sendNotification("OPEN_RED_OPEN");
         }
         else if(param1.localData == 1)
         {
            facade.sendNotification("OPEN_KAI_HULU");
         }
         else if(param1.localData == 2)
         {
            facade.sendNotification("OPEN_JIN_QIU");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RedPacketProxy");
         facade.removeMediator("RED_LOG_MEDIATOR");
         facade.removeMediator("RED_OPEN_MEDIATOR");
         facade.removeMediator("KAI_HULU_MEDIATOR");
         facade.removeMediator("JIN_QIU_MEDIATOR");
         facade.removeMediator("BATCH_MEDIATOR");
      }
   }
}

