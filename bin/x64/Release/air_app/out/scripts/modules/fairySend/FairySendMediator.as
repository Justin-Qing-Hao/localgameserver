package modules.fairySend
{
   import modules.BasicMediator;
   import modules.fairySend.model.FSendManager;
   import modules.fairySend.model.FairySendProxy;
   import modules.fairySend.view.FSSelectMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairySendMediator extends BasicMediator
   {
      
      private var viewer:FairySendModule;
      
      private var proxy:FairySendProxy;
      
      public function FairySendMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FairySendModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         this.viewer.addCover(0.5);
         if(e.dataType == "btn_add")
         {
            facade.sendNotification("OPEN_MID_CONTROL",e.data);
         }
         else if(e.dataType == "btn_go")
         {
            proxy.start(e.data);
         }
         else if(e.dataType == "btn_reward")
         {
            proxy.reward(e.data);
         }
         else if(e.dataType == "btn_return")
         {
            proxy.againSure(0,Unify.tip(966,FSendManager.getIns().helpVo.sendTicket)).backFunction = function():void
            {
               proxy.reset(e.data);
            };
         }
         else if(e.dataType == "btn_complete")
         {
            proxy.againSure(0,Unify.tip(965,FSendManager.getIns().helpVo.completeTicket)).backFunction = function():void
            {
               proxy.complete(e.data);
            };
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new FairySendProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new FSSelectMediator("MID_CONTROL_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btn_refresh")
         {
            if(viewer.numRefresh > 0)
            {
               proxy.refresh({"type":0});
            }
            else
            {
               proxy.againSure(0,Unify.tip(963,FSendManager.getIns().helpVo.refreshTicket)).backFunction = function():void
               {
                  proxy.refresh({"type":1});
               };
            }
         }
         else if(btnName == "btn_add")
         {
            proxy.againSure(0,Unify.tip(964,FSendManager.getIns().helpVo.sendTicket)).backFunction = function():void
            {
               proxy.addNum({});
            };
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("FS_REFRESH");
         nameList.push("FS_ADDNUM");
         nameList.push("FS_REWARD");
         nameList.push("FS_SEND");
         nameList.push("FS_SELECT");
         nameList.push("UPDATE_NUM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "FS_REFRESH":
               viewer.update();
               break;
            case "FS_ADDNUM":
               viewer.update();
               break;
            case "FS_REWARD":
               viewer.update();
               break;
            case "FS_SEND":
               viewer.update();
               break;
            case "FS_SELECT":
               viewer.select(param1.getBody());
               break;
            case "UPDATE_NUM":
               viewer.updateNum();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("FairySendProxy");
         facade.removeMediator("MID_CONTROL_MEDIATOR");
      }
   }
}

