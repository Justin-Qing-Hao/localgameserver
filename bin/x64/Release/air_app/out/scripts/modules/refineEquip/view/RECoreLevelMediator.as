package modules.refineEquip.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;

   public class RECoreLevelMediator extends REAbcMediator
   {

      public function RECoreLevelMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new RECoreLevelView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }

      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
            viewer.itemVo = null;
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CORE_LEVEL_MEDIATOR"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_CORE_LEVEL_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
            this.itemVo = param1.getBody() as ItemVo;
         }
      }

      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}
