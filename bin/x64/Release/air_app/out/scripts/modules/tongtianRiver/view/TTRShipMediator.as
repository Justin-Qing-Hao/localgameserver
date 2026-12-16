package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.TTRManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTRShipMediator extends EventMediator
   {
      
      private var viewer:TTRShipView = new TTRShipView();
      
      private var proxy:TTRProxy;
      
      public function TTRShipMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TTRProxy") as TTRProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = TTRManager.getIns().commonVo.propPackageNum;
         if(BagModelManager.getIns().checkCommonHasEmpty(_loc2_))
         {
            proxy.beginAttack(param1.data);
         }
         else
         {
            proxy.alert(0,Unify.tip(407,_loc2_));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TTR_SHIP","UPDATE_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TTR_SHIP":
               container.addChild(viewer);
               proxy.getEscortList({});
               break;
            case "UPDATE_LIST":
               viewer.setInitDataHandler();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

