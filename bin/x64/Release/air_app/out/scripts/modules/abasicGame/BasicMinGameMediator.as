package modules.abasicGame
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BasicMinGameMediator extends EventMediator
   {
      
      protected var viewer:BasicMinGameView;
      
      protected var proxy:BMProxy;
      
      protected var type:int;
      
      public function BasicMinGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("BMProxy") as BMProxy;
         viewer.newAddEventListener("over",gameOver);
      }
      
      override protected function initView() : void
      {
         viewer = new BasicMinGameView();
      }
      
      protected function gameOver(param1:MoonEvent) : void
      {
         container.addChild(viewer);
         if(type == 0)
         {
            facade.sendNotification("CMD_SHOW_ITEM_GAME_OVER",{
               "isDirectShow":true,
               "texts":["练习模式无奖励"]
            });
         }
         else
         {
            proxy.gameOver(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.close();
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME_RANK","CLOSE_SHOW_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_GAME_RANK":
               type = int(param1.getBody());
               container.stage.addChild(viewer);
               viewer.open();
               viewer.restart();
               break;
            case "CLOSE_SHOW_ITEM":
               viewer.close();
               viewer.removeFromParent();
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

