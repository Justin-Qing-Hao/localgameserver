package modules.danFang.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.danFang.model.DanFangProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DanPeiFangMediator extends EventMediator
   {
      
      private var viewer:DanPeiFangView = new DanPeiFangView();
      
      private var proxy:DanFangProxy;
      
      public function DanPeiFangMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DanFangProxy") as DanFangProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DANPEI"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_DANPEI" === _loc2_)
         {
            container.addChild(viewer);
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

