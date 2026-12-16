package modules.danFang
{
   import com.ywxgame.models.manager.DanFangManager;
   import modules.BasicMediator;
   import modules.danFang.model.DanFangProxy;
   import modules.danFang.view.DanPeiFangMediator;
   import modules.danFang.view.DanRankMediator;
   import modules.danFang.view.DanRewardMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DanFangMediator extends BasicMediator
   {
      
      private var viewer:DanFangModule;
      
      private var proxy:DanFangProxy;
      
      public function DanFangMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as DanFangModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_DANPEI",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DanFangProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DanRewardMediator("MED_DANITEM",viewComponent,moduleName));
         facade.registerMediator(new DanPeiFangMediator("MED_DANPEI",viewComponent,moduleName));
         facade.registerMediator(new DanRankMediator("MED_RANK",viewComponent,moduleName));
         facade.sendNotification("OPEN_DANITEM");
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var ticket:int;
         var grade:String;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btnMake")
         {
            if(viewer.can)
            {
               proxy.make(viewer.param);
            }
         }
         else if(btnName == "btnMakeTicket")
         {
            ticket = int(DanFangManager.getIns().helpVo.mustTicket.split(";")[DanFangManager.getIns().level - 1]);
            grade = DanFangManager.getIns().helpVo.grade.split(";")[DanFangManager.getIns().level - 1];
            proxy.againSure(0,Unify.tip(1018,[ticket,grade])).backFunction = function():void
            {
               proxy.makeTicket({});
            };
         }
         else if(btnName == "btnUpgrade")
         {
            proxy.againSure(1026).backFunction = function():void
            {
               proxy.upgrade({});
            };
         }
         else if(btnName == "btn_openWeb")
         {
            Unify.openWebByUrl(DanFangManager.getIns().helpVo.url);
         }
         else if(btnName == "btnCd")
         {
            ticket = int(DanFangManager.getIns().helpVo.openTicket.split(";")[DanFangManager.getIns().level - 1]);
            proxy.againSure(0,Unify.tip(1038,ticket)).backFunction = function():void
            {
               proxy.delectCd({});
            };
         }
         else if(btnName == "btnRank")
         {
            facade.sendNotification("OPEN_RANK");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_DANFANG");
         nameList.push("SHOW_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_DANFANG":
               viewer.update();
               break;
            case "SHOW_ITEM":
               viewer.showItem(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DanFangProxy");
         facade.removeMediator("MED_DANITEM");
         facade.removeMediator("MED_DANPEI");
         facade.removeMediator("MED_RANK");
      }
   }
}

