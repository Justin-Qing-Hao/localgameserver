package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWWaitMediator extends EventMediator
   {
      
      private var viewer:PWWaitView = new PWWaitView();
      
      private var proxy:PetWarProxy;
      
      public function PWWaitMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWarProxy") as PetWarProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            proxy.startMatch({});
         }
         else
         {
            proxy.cancelMatch({});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               if(viewer.isMatch)
               {
                  proxy.cancelMatch({});
               }
               break;
            case "btn_bag":
               facade.sendNotification("OPEN_BAG",null,"TYPE_SELECT");
               break;
            case "btn_setFight":
               facade.sendNotification("OPEN_FIGHT_GROUP");
               break;
            case "btn_hl":
               facade.sendNotification("OPEN_FULU");
               break;
            case "btn_tf":
               facade.sendNotification("OPEN_TIANFU");
               break;
            case "btn_rank":
               facade.sendNotification("OPEN_RANK");
               break;
            case "btn_log":
               facade.sendNotification("OPEN_LOG");
               break;
            case "btn_shop":
               facade.sendNotification("CMD_CREATE_MODULE",42,"shop");
               break;
            case "btn_reward_season":
               viewer.alert(0,"暂未开放");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WAIT","START_MATCH","CANCEL_MATCH","PVP_TIME_CANCEL","LOAD_PETPVP_GAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WAIT":
               container.addChild(viewer);
               viewer.initData();
               break;
            case "START_MATCH":
               viewer.startTime();
               break;
            case "PVP_TIME_CANCEL":
            case "CANCEL_MATCH":
               viewer.cancelTime();
               break;
            case "LOAD_PETPVP_GAME":
               viewer.startLoad(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

