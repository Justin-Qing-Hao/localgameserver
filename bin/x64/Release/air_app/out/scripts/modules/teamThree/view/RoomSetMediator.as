package modules.teamThree.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.teamThree.model.TeamThreeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RoomSetMediator extends EventMediator
   {
      
      private var viewer:RoomSetView = new RoomSetView();
      
      public function RoomSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:TeamThreeProxy = null;
         viewer.removeFromParent();
         if(param1 != "btn_close")
         {
            if(param1 == "btn_sure")
            {
               _loc2_ = new TeamThreeProxy();
               _loc2_.setRoom(viewer.param);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TEAM_ROOM_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TEAM_ROOM_SET" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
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

