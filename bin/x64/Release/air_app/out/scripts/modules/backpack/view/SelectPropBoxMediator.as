package modules.backpack.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.backpack.model.BackpackProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectPropBoxMediator extends EventMediator
   {
      
      private var viewer:SelectPropBoxView = new SelectPropBoxView();
      
      private var container:Sprite;
      
      private var proxy:BackpackProxy;
      
      public function SelectPropBoxMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("BackpackProxy") as BackpackProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         if(param1 == "btn_sure")
         {
            _loc2_ = viewer.param;
            if(viewer.selectIndex < 0)
            {
               proxy.alert(0,"请选择一项你想要的");
               return;
            }
            if(proxy.isCanUse(_loc2_))
            {
               return;
            }
            proxy.selectPropBox(_loc2_);
         }
         else if(param1 == "btnMax")
         {
            viewer.onMaxClick();
            return;
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT_PROP_BOX"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SELECT_PROP_BOX" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

