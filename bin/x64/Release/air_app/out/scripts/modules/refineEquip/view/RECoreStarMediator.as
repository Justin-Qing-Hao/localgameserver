package modules.refineEquip.view
{
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;

   public class RECoreStarMediator extends REAbcMediator
   {

      public function RECoreStarMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new RECoreStarView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }

      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_submit")
         {
            if(!RECoreStarView(viewer).hasItem)
            {
               proxy.alert(0,"道具不足");
               return;
            }
            if(RECoreStarView(viewer).index == 0)
            {
               proxy.enhanceStar(viewer.param);
            }
            else
            {
               proxy.advance(viewer.param);
            }
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CORE_STAR_MEDIATOR","UPDATE_VIEW"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_CORE_STAR_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
            RECoreStarView(viewer).setData(param1.getBody());
         }
      }

      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}
