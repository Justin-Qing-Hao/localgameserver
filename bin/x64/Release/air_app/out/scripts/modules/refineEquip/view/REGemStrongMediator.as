package modules.refineEquip.view
{
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;

   public class REGemStrongMediator extends REAbcMediator
   {

      private var nTime:Number = 0;

      private var nData:Object;

      public function REGemStrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REGemStrongView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }

      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_submit")
         {
            if(!REGemStrongView(viewer).hasProp)
            {
               return;
            }
            viewer.setBtnEnabledByTime(param1);
            startStrong();
         }
      }

      public function startStrong() : void
      {
         proxy.strong(viewer.param);
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_GEM_STRONG_MEDIATOR","UPDATE_VIEW"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_GEM_STRONG_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
            REGemStrongView(viewer).setData(param1.getBody());
         }
      }

      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}
