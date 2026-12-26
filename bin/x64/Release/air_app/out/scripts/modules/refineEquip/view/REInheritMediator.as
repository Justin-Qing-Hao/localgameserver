package modules.refineEquip.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;

   public class REInheritMediator extends REAbcMediator
   {

      public function REInheritMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REInheritView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }

      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == "btn_close")
         {
            REInheritView(viewer).clear();
            viewer.removeFromParent();
            viewer.itemVo = null;
         }
         else if(param1 == "btnSumbit")
         {
            _loc2_ = int(REInheritView(viewer).overstep);
            if(_loc2_ > 0)
            {
               proxy.againSure(0,Unify.tip(816,_loc2_)).backFunction = send;
            }
            else
            {
               send();
            }
         }
      }

      protected function send() : void
      {
         proxy.inherit(REInheritView(viewer).param);
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_INHERIT_MEDIATOR"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_INHERIT_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
            this.itemVo = param1.getBody() as ItemVo;
         }
      }

      public function setStone(param1:Object) : void
      {
         REInheritView(viewer).setStone(param1);
      }

      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}
