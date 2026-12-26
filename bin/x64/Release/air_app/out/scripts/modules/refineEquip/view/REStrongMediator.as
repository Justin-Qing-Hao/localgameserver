package modules.refineEquip.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;

   public class REStrongMediator extends REAbcMediator
   {

      protected var isStrongAll:Boolean = false;

      public function REStrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REStrongView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("over",onClick);
      }

      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_submit")
         {
            if(!REStrongView(viewer).hasProp)
            {
               return;
            }
            viewer.setBtnEnabledByTime(param1);
            startStrong();
         }
         else if(param1 == "btn_submit_1")
         {
            if(itemVo)
            {
               this.isStrongAll = true;
               this.strongAll();
            }
            else
            {
               viewer.alert(163);
            }
         }
      }

      protected function onClick(param1:MoonEvent) : void
      {
         viewer.removeCover();
         this.strongCancel();
      }

      protected function strongAll() : void
      {
      }

      private function strongCancel() : void
      {
         this.isStrongAll = false;
         REStrongView(viewer).addBtnTop(false);
      }

      public function startStrong() : void
      {
         proxy.strong(viewer.param);
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_STRONG_MEDIATOR","STRONG_COMPLETE","INPUT_ERROR_CANCEL","UPDATE_SHOP","scene.itemHandler.propExchange","UPDATE_VIEW"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_STRONG_MEDIATOR":
               container.addChild(viewer);
               break;
            case "STRONG_COMPLETE":
               this.strongAll();
               this.addCancelBtn();
               break;
            case "INPUT_ERROR_CANCEL":
               if(viewer.parent)
               {
                  this.strongCancel();
               }
               break;
            case "UPDATE_SHOP":
            case "scene.itemHandler.propExchange":
               viewer.buyCallBack();
         }
      }

      public function setStone(param1:Object) : void
      {
         // 强化石是堆叠材料。原版以实体编号区别装备与材料，保留背包中原物品的编号。
         var stone:ItemVo = ItemVo(param1).clone;
         stone.entityId = null;
         REStrongView(viewer).setStone(stone);
      }

      private function addCancelBtn() : void
      {
         if(viewer.parent)
         {
            viewer.stage.addChild(REStrongView(viewer).btnCancel);
         }
      }
   }
}
