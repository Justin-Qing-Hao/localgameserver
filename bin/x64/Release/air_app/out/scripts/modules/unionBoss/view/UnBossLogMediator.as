package modules.unionBoss.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.unionBoss.model.UnionBossProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnBossLogMediator extends EventMediator
   {
      
      private var viewer:UnBossLogView = new UnBossLogView();
      
      private var proxy:UnionBossProxy;
      
      public function UnBossLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("UnionBossProxy") as UnionBossProxy;
      }
      
      private function sendMessage() : void
      {
         proxy.getLog({"leagueId":UnionManager.getIns().myUnionId});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LOG","scene.leagueHandler.getBossCopyReport"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         switch(param1.getName())
         {
            case "OPEN_LOG":
               viewer.visible = false;
               container.addChild(viewer);
               this.sendMessage();
               break;
            case "scene.leagueHandler.getBossCopyReport":
               viewer.visible = true;
               _loc2_ = param1.getBody().data;
               if(_loc2_)
               {
                  viewer.setData(_loc2_);
               }
               else
               {
                  viewer.removeFromParent();
                  viewer.alert(0,"无挑战日志");
               }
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

