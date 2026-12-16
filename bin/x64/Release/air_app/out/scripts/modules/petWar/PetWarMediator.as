package modules.petWar
{
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.petWar.model.PetWarProxy;
   import modules.petWar.view.PWBagMediator;
   import modules.petWar.view.PWFightGroupMediator;
   import modules.petWar.view.PWFuLuMediator;
   import modules.petWar.view.PWLogMediator;
   import modules.petWar.view.PWRankMediator;
   import modules.petWar.view.PWSelectMediator;
   import modules.petWar.view.PWTianFuMediator;
   import modules.petWar.view.PWWaitMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetWarMediator extends BasicMediator
   {
      
      private var viewer:PetWarModule;
      
      private var proxy:PetWarProxy;
      
      public function PetWarMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetWarModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PetWarProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PWBagMediator("MED_BAG",viewComponent,moduleName));
         facade.registerMediator(new PWFightGroupMediator("MED_FIGHT_GROUP",viewComponent,moduleName));
         facade.registerMediator(new PWSelectMediator("MED_SELECT",viewComponent,moduleName));
         facade.registerMediator(new PWWaitMediator("MED_WAIT",viewComponent,moduleName));
         facade.registerMediator(new PWLogMediator("MED_LOG",viewComponent,moduleName));
         facade.registerMediator(new PWTianFuMediator("MED_TIANFU",viewComponent,moduleName));
         facade.registerMediator(new PWFuLuMediator("MED_FULU",viewComponent,moduleName));
         facade.registerMediator(new PWRankMediator("MED_RANK",viewComponent,moduleName));
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btnPvp":
               facade.sendNotification("OPEN_WAIT");
               break;
            case "btnPve":
               viewer.alert(0,"暂未开放");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("INFO_INIT_COM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("INFO_INIT_COM" === _loc2_)
         {
            this.viewer.initRole();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         var value:Object = param1;
         if(value.localData == "match")
         {
            setTimeout(function():void
            {
               buttonHandler("btnPvp");
            },500);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetWarProxy");
         facade.removeMediator("MED_BAG");
         facade.removeMediator("MED_FIGHT_GROUP");
         facade.removeMediator("MED_SELECT");
         facade.removeMediator("MED_WAIT");
         facade.removeMediator("MED_LOG");
         facade.removeMediator("MED_TIANFU");
         facade.removeMediator("MED_FULU");
         facade.removeMediator("MED_RANK");
      }
   }
}

