package modules.refineEquip.view
{
   import flash.display.Sprite;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;

   public class REMakeMediator extends REAbcMediator
   {

      public function REMakeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REMakeView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }

      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:Object = null;
         if(param1 == "btn_submit")
         {
            if(REMakeView(viewer).hasItem)
            {
               proxy.make(viewer.param);
            }
            else
            {
               viewer.alert(0,"道具不足");
            }
         }
         else
         {
            _loc3_ = param1.split("btnGoGet");
            if(_loc3_.length == 2)
            {
               _loc2_ = int(_loc3_[1]);
               _loc4_ = viewer.targetIdNum[_loc2_];
               Unify.openModule("propExchange",_loc4_);
            }
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_MAKE_MEDIATOR","UPDATE_SHOP","scene.itemHandler.propExchange","UPDATE_VIEW"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MAKE_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_SHOP":
            case "scene.itemHandler.propExchange":
               viewer.updateView();
         }
      }
   }
}
