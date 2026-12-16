package modules.fairySend.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.fairySend.model.FairySendProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FSSelectMediator extends EventMediator
   {
      
      private var viewer:FSSelectView = new FSSelectView();
      
      private var proxy:FairySendProxy;
      
      public function FSSelectMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FairySendProxy") as FairySendProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnGo")
         {
            if(viewer.itemVo)
            {
               facade.sendNotification("FS_SELECT",viewer.itemVo);
               viewer.removeFromParent();
            }
            else
            {
               viewer.alert(0,"请选择幻兽");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_CONTROL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_MID_CONTROL" === _loc2_)
         {
            container.addChild(viewer);
            viewer.itemVo = null;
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

