package modules.teacherStudent.view.wantReward
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LevelRewardMediator extends TSBasicMediator
   {
      
      private var viewer:LevelRewardView = new LevelRewardView();
      
      public function LevelRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.lvlReward(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_LEVEL_REWARD");
         nameList.push("UPDATE_LEVEL_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_LEVEL_REWARD":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_LEVEL_REWARD":
               viewer.update();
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

