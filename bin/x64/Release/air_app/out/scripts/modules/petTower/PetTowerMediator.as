package modules.petTower
{
   import com.ywxgame.models.manager.PetTowerManager;
   import modules.BasicMediator;
   import modules.petTower.model.PTProxy;
   import modules.petTower.view.PTLayoutMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetTowerMediator extends BasicMediator
   {
      
      private var viewer:PetTowerModule;
      
      private var proxy:PTProxy;
      
      public function PetTowerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetTowerModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.dataType == "GO_RESET")
         {
            proxy.reset(viewer.param);
         }
         else if(e.data == 0)
         {
            if(PetTowerManager.getIns().hasPetFight)
            {
               proxy.startFight(viewer.param);
            }
            else
            {
               viewer.alert(0,"必须有一只宠物出战才可以挑战");
            }
         }
         else
         {
            proxy.againSure(1223).backFunction = function():void
            {
               proxy.goNextLayer({});
            };
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PTProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PTLayoutMediator("MEDIATOR_LAYOUT",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var day:int;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         switch(btnName)
         {
            case "btn_layout":
               facade.sendNotification("OPEN_LAYOUT");
               break;
            case "btn_shop":
               proxy.openShop(24);
               break;
            case "btn_prev":
               day = PetTowerManager.getIns().getCurrLayerVo().returnCD;
               proxy.againSure(0,Unify.tip(1231,day)).backFunction = function():void
               {
                  proxy.goPrevLayer({});
               };
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TEAM");
         nameList.push("UPDATE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_TEAM":
               viewer.updateMyTeam();
               break;
            case "UPDATE_VIEW":
               viewer.updateData();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PTProxy");
         facade.removeMediator("MEDIATOR_LAYOUT");
      }
   }
}

