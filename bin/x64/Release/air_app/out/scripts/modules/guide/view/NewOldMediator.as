package modules.guide.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewOldMediator extends EventMediator
   {
      
      private var viewer:NewOldView = new NewOldView();
      
      private var bagType:int;
      
      public function NewOldMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
         if(param1 == "btnNew")
         {
            facade.sendNotification("OPEN_ARROW_MEDIATOR");
         }
         else
         {
            facade.sendNotification("CLOSE_GUIDE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NEW_OLD_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_NEW_OLD_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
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

