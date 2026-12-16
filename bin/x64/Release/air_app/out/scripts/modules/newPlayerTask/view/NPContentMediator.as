package modules.newPlayerTask.view
{
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.Sprite;
   import models.vo.module.NewPlayerTaskVo;
   import modules.EventMediator;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NPContentMediator extends EventMediator
   {
      
      private var viewer:NPContentView = new NPContentView();
      
      private var proxy:NewPlayerTaskProxy;
      
      public function NPContentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("NewPlayerTaskProxy") as NewPlayerTaskProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:TaskDataVo = param1.data.taskDataVo;
         var _loc3_:NewPlayerTaskVo = param1.data.newPlayerTaskVo;
         if(_loc2_.status == 2)
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            facade.sendNotification("CLOSE_MODULE");
            proxy.openModule(_loc3_.openModule,_loc3_.openModuleParam,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NP_CONTENT","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_NP_CONTENT":
               container.addChild(viewer);
               setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.update();
         }
      }
      
      private function setData(param1:Object) : void
      {
         var _loc2_:Object = proxy.getDataByDay(int(param1));
         viewer.setData(_loc2_);
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

