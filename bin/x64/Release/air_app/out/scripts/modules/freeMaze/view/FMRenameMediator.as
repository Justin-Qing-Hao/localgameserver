package modules.freeMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMRenameMediator extends EventMediator
   {
      
      private var viewer:FMRenameView = new FMRenameView();
      
      private var proxy:FMProxy;
      
      private var data:Object;
      
      public function FMRenameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = null;
         if(param1 == "btn_sure")
         {
            _loc2_ = viewer.getParam();
            data["name"] = _loc2_;
            if(FMRenameView(viewer).hasItem)
            {
               proxy.rename(data);
               viewer.removeFromParent();
            }
            else
            {
               proxy.alert(0,"迷宫币不足");
            }
         }
         else
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RENAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_RENAME" === _loc2_)
         {
            data = param1.getBody();
            container.addChild(viewer);
            viewer.updateItem();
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

