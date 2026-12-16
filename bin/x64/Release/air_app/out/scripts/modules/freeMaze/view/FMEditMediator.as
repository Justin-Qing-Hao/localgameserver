package modules.freeMaze.view
{
   import flash.display.Sprite;
   import localfix.LocalFreeMazeUI;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.MazeDataManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMEditMediator extends EventMediator
   {
      
      private var viewer:FMEditView = new FMEditView();
      
      private var proxy:FMProxy;
      
      public function FMEditMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("up recommend",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.saveRelease(param1.data);
         }
         else
         {
            proxy.recommend(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String;
         if(LocalFreeMazeUI.editorButton(param1,this.viewer))
         {
            return;
         }
         btnName = param1;
         viewer.removeEditData();
         switch(btnName)
         {
            case "btn_close":
               viewer.removeFromParent();
               facade.sendNotification("UPDATE_HOME");
               break;
            case "btn_upload":
               FMProxy.checkItemLimit();
               viewer.openUpload();
               break;
            case "btn_play":
               viewer.play();
               break;
            case "btn_recommend":
               viewer.openRecommend();
               break;
            case "btn_skin":
               facade.sendNotification("OPEN_SKIN");
               break;
            case "btn_playRecord":
               viewer.playRecord();
               break;
            case "btn_recreate":
               viewer.againSure(0,"确定创建新迷宫并覆盖旧迷宫？").backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     var _loc1_:String = MazeDataManager.getIns().recreate();
                     viewer.setData(_loc1_);
                  };
               })();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EDIT","update save recommend","save data"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_EDIT":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "update save recommend":
               viewer.updateBtn();
               break;
            case "save data":
               viewer.saveData();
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

