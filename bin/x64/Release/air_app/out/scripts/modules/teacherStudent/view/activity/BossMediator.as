package modules.teacherStudent.view.activity
{
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.TSManager;
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BossMediator extends TSBasicMediator
   {
      
      private var viewer:BossView = new BossView();
      
      public function BossMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = viewer.getType();
         var _loc2_:Object = param1.data;
         _loc2_["type"] = "master";
         if(_loc3_ == 0)
         {
            _loc2_["roomId"] = TSManager.getIns().roomId;
         }
         if(JudgmentManager.getIns().hasEmptyBagNumByLevelId(_loc2_.dungeonId))
         {
            proxy.openModule("createTeam",_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btnSure":
               proxy.teach({});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_BOSS");
         nameList.push("UPDATE_BOSS");
         nameList.push("onMasterRoom");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_BOSS":
               viewer.setType(Number(_loc2_));
               container.addChild(viewer);
               viewer.update();
               break;
            case "onMasterRoom":
               TSManager.getIns().roomData = _loc2_;
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "UPDATE_BOSS":
               if(viewer.parent)
               {
                  viewer.update();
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

