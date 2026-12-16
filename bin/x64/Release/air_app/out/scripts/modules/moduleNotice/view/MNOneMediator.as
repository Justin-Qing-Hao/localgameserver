package modules.moduleNotice.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.moduleNotice.model.MNProxy;
   import modules.task.model.TaskProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MNOneMediator extends EventMediator
   {
      
      private var viewer:MNOneView = new MNOneView();
      
      private var proxy:MNProxy;
      
      public function MNOneMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MNProxy") as MNProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         proxy.commit(viewer.param);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TASK_NAVIGATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = param1.getName();
         if("UPDATE_TASK_NAVIGATE" === _loc3_)
         {
            _loc2_ = param1.getBody();
            if(_loc2_ && TaskProxy.getTaskLabel(_loc2_.id) == 94)
            {
               container.addChild(viewer);
               viewer.setData(_loc2_);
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

