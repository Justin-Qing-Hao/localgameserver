package modules.sweep
{
   import modules.BasicMediator;
   import modules.sweep.model.SweepProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SweepMediator extends BasicMediator
   {
      
      private var viewer:SweepModule;
      
      private var proxy:SweepProxy;
      
      public function SweepMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SweepModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var type:int;
         var str:String;
         var send:*;
         var e:MoonEvent = param1;
         if(e.data.type == "propItem")
         {
            facade.sendNotification("CMD_USE_ITEM",e.data);
         }
         else if(proxy.getHasEmptyPropbody(viewer.sweepVo))
         {
            send = function():void
            {
               proxy.start({
                  "mid":viewer.sweepVo.id,
                  "type":type
               });
            };
            if(viewer.sweepVo.type == 3)
            {
               proxy.startChapter({"mid":viewer.sweepVo.id});
               return;
            }
            type = 0;
            if(!viewer.isAgain)
            {
               send();
               viewer.addCover(0.5);
            }
            else
            {
               type = 1;
               str = viewer.againTips + "？";
               viewer.againSure(0,str).backFunction = send;
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SweepProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_add")
         {
            viewer.addPropPanel();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SWEEP","USE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_SWEEP":
               viewer.update(param1.getBody());
               break;
            case "USE_ITEM":
               viewer.alert(0,"使用成功，扫荡能量+10");
               viewer.updatePropPanel();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SweepProxy");
      }
   }
}

