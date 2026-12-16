package modules.demonTower.view
{
   import com.ywxgame.models.manager.DTManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DTRewardMediator extends EventMediator
   {
      
      private var viewer:DTRewardView = new DTRewardView();
      
      public function DTRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnSure")
         {
            DTManager.getIns().addCnt = viewer.addCnt;
         }
         viewer.removeFromParent();
         facade.sendNotification("UPDATE_REWARD");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DT_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_DT_REWARD" === _loc2_)
         {
            container.addChild(viewer);
            viewer.updateProp();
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

