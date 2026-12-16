package modules.refine.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class InheritMediator extends AbcRefineMediator
   {
      
      public function InheritMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new InheritView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == "btn_close")
         {
            InheritView(viewer).clear();
            viewer.removeFromParent();
            viewer.itemVo = null;
         }
         else if(param1 == "btnSumbit")
         {
            _loc2_ = int(InheritView(viewer).overstep);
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
         proxy.inherit(InheritView(viewer).param);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INHERIT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_INHERIT_MEDIATOR" === _loc2_)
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

