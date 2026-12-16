package modules.union.view
{
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionCreateMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionCreateView = new UnionCreateView();
      
      private var bagType:int;
      
      public function UnionCreateMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_UNION");
         }
         else
         {
            proxy.create(viewer.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_CREATE_MEDIATOR","scene.leagueHandler.createLeague"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UNION_CREATE_MEDIATOR":
               container.addChild(viewer);
               break;
            case "scene.leagueHandler.createLeague":
               viewer.removeFromParent();
               facade.sendNotification("OPEN_MY_UNION_MEDIATOR");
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

