package modules.cloudLadder
{
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.cloudLadder.model.CLDataVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.view.CLRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CloudLadderMediator extends BasicMediator
   {
      
      private var viewer:CloudLadderModule;
      
      private var proxy:CloudLadderProxy;
      
      public function CloudLadderMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CloudLadderModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("update",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:CLDataVo = null;
         if(param1.type == "change")
         {
            proxy.startTicket({
               "type":1,
               "point":param1.data
            });
         }
         else
         {
            _loc2_ = param1.data as CLDataVo;
            if(_loc2_.give.length > 0)
            {
               facade.sendNotification("CMD_SHOW_ITEM",param1.data);
            }
            else if(_loc2_.event == 1)
            {
               viewer.alert(440);
               viewer.updateFree();
            }
            else if(_loc2_.event == 2)
            {
               viewer.initNextData();
               viewer.alert(0,ItemVoManager.getIns().getTipReplace(441,viewer.vo.point));
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CloudLadderProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CLRewardMediator("CLREWARD_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLSTART");
         nameList.push("CLOSE_SHOW_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLSTART":
               viewer.startHandler(param1.getBody());
               break;
            case "CLOSE_SHOW_ITEM":
               viewer.initNextData();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn1":
               if(viewer.remain > 0 || viewer.isFree)
               {
                  proxy.start({});
               }
               else
               {
                  proxy.startTicket({"type":0});
               }
               break;
            case "btn2":
               viewer.openDiceView();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CloudLadderProxy");
         facade.removeMediator("CLREWARD_MEDIATOR");
      }
   }
}

