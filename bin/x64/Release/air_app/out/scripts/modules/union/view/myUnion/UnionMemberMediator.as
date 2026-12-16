package modules.union.view.myUnion
{
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionMemberMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionMemberView = new UnionMemberView();
      
      public function UnionMemberMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.type == 0)
         {
            proxy.kick(_loc2_);
         }
         else
         {
            proxy.setJob(_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_MEMBER_MEDIATOR","CLOSE_VIEW","UPDATE_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_UNION_MEMBER_MEDIATOR":
               container.addChild(viewer);
               viewer.setData();
               break;
            case "UPDATE_LIST":
               if(viewer.parent)
               {
                  viewer.setData();
                  viewer.updateCurrPage(0);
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

