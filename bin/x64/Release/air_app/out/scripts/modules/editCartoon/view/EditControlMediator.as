package modules.editCartoon.view
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class EditControlMediator extends EventMediator
   {
      
      private var viewer:EditControlView = new EditControlView();
      
      private var data:Object;
      
      public function EditControlMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CONTROL_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_CONTROL_VIEW" === _loc2_)
         {
            data = param1.getBody();
            this.addAsset();
         }
      }
      
      protected function addAsset() : void
      {
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("mission"),"swf",onLoadComplete);
      }
      
      protected function onLoadComplete(... rest) : void
      {
         viewer.setData(data);
         container.addChild(viewer);
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

