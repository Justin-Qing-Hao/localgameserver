package modules.footBall.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.footBall.model.FootBallProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FBGameMediator extends EventMediator
   {
      
      private var viewer:FBGameView = new FBGameView();
      
      private var proxy:FootBallProxy;
      
      public function FBGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetElfProxy") as FootBallProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_GAME" === _loc2_)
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

