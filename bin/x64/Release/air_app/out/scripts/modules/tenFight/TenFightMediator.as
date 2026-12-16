package modules.tenFight
{
   import com.ywxgame.models.manager.HaloManager;
   import modules.BasicMediator;
   import modules.teamThree.controller.TTPasswordCmd;
   import modules.teamThree.view.RoomSetMediator;
   import modules.tenFight.model.TenFightProxy;
   import modules.tenFight.view.TenHallMediator;
   import modules.tenFight.view.TenRoomMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TenFightMediator extends BasicMediator
   {
      
      private var viewer:TenFightModule;
      
      private var proxy:TenFightProxy;
      
      public function TenFightMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TenFightModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnCreate")
         {
            if(HaloManager.getIns().hasRemain)
            {
               proxy.create();
            }
            this.viewer.addCover(2);
         }
         else if(param1 == "btnJoin")
         {
            if(HaloManager.getIns().hasRemain)
            {
               proxy.enterHall({});
            }
            this.viewer.addCover(2);
         }
         else if(param1 == "btnShop")
         {
            proxy.openModule("shop",{"type":32});
         }
         else if(param1 == "btnResolve")
         {
            proxy.openModule("gemResolve",{"type":"RESOLVE_HALOITEM_OPEN"});
         }
         else if(param1 == "btn_add")
         {
            proxy.buy(viewer.param);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TenFightProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new RoomSetMediator("TEAM_ROOM_SET",viewComponent,moduleName));
         facade.registerMediator(new TenRoomMediator("TEAM_ROOM",viewComponent,moduleName));
         facade.registerMediator(new TenHallMediator("TEAM_HALL",viewComponent,moduleName));
         facade.registerCommand("CMD_PASSWORD_VIEW",TTPasswordCmd);
         proxy.requestDungeonId();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_DUNGEONID");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               viewer.update();
               break;
            case "UPDATE_DUNGEONID":
               viewer.initProp(Number(param1.getBody()));
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CreateTeamProxy");
         facade.removeMediator("TEAM_ROOM");
         facade.removeMediator("TEAM_HALL");
         facade.removeMediator("TEAM_ROOM_SET");
         facade.removeCommand("CMD_PASSWORD_VIEW");
      }
   }
}

