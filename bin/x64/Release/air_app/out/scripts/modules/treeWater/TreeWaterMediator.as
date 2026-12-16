package modules.treeWater
{
   import modules.BasicMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import modules.treeWater.view.TenWaterMediator;
   import modules.treeWater.view.TreeWaterFriendMediator;
   import modules.treeWater.view.TreeWaterLogMediator;
   import modules.treeWater.view.TreeWaterRewardMediator;
   import modules.treeWater.view.TreeWaterTaskMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeWaterMediator extends BasicMediator
   {
      
      private var viewer:TreeWaterModule;
      
      private var proxy:TreeWaterProxy;
      
      public function TreeWaterMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TreeWaterModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_TREE_WATER_TASK");
         }
         else
         {
            facade.sendNotification("OPEN_TREE_WATER_REWARD");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TreeWaterProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TreeWaterTaskMediator("TREE_WATER_TASK",viewComponent,moduleName));
         facade.registerMediator(new TreeWaterRewardMediator("TREE_WATER_REWARD",viewComponent,moduleName));
         facade.registerMediator(new TreeWaterFriendMediator("TREE_WATER_FRIEND",viewComponent,moduleName));
         facade.registerMediator(new TenWaterMediator("TEN_WATER",viewComponent,moduleName));
         facade.registerMediator(new TreeWaterLogMediator("T_W_LOG",viewComponent,moduleName));
         proxy.getInfo({});
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList = ["UPDATE_TREE","UPDATE_WATER","PLAYER_EFFECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TREE":
               viewer.updateData(param1.getBody().data);
               break;
            case "UPDATE_WATER":
               viewer.updateWater2(int(param1.getBody()));
               break;
            case "PLAYER_EFFECT":
               viewer.kettle.gotoAndPlay(1);
               viewer.updateWater1();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btnCopy":
               Unify.copyString(viewer.myCode);
               break;
            case "btnGo":
               if(viewer.oldKey == viewer.friendCode)
               {
                  viewer.alert(0,"请输入邀请码");
                  return;
               }
               proxy.goFriend({"rid":viewer.friendCode});
               break;
            case "btnWater1":
               facade.sendNotification("OPEN_TEN_WATER");
               break;
            case "btnWater2":
               proxy.myWater({});
               break;
            case "btnSow":
               proxy.sow({});
               break;
            case "btnLog":
               facade.sendNotification("OPEN_T_W_LOG");
               break;
            case "btnWeb":
               Unify.openWebByUrl(TreeWaterProxy.helpVo.url);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TreeWaterProxy");
         facade.removeMediator("TREE_WATER_TASK");
         facade.removeMediator("TREE_WATER_REWARD");
         facade.removeMediator("TREE_WATER_FRIEND");
         facade.removeMediator("TEN_WATER");
         facade.removeMediator("T_W_LOG");
      }
   }
}

