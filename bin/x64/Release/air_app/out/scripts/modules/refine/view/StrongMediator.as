package modules.refine.view
{
   import flash.display.Sprite;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StrongMediator extends AbcRefineMediator
   {
      
      protected var isStrongAll:Boolean = false;
      
      public function StrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new StrongView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("over",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_submit")
         {
            if(StrongView(viewer).checkItemIsEnough(startStrong))
            {
               viewer.setBtnEnabledByTime(param1);
               startStrong();
            }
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
         else if(param1 == "btnGoGet")
         {
            Unify.openModule("propExchange",viewer.targetIdNum);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         viewer.removeCover();
         this.strongCancel();
      }
      
      protected function strongAll() : void
      {
         if(this.isStrongAll)
         {
            if(StrongView(viewer).isMaxLevel)
            {
               this.strongCancel();
            }
            else if(StrongView(viewer).isNoSprite)
            {
               viewer.alert(0,"灵魂不足");
               this.strongCancel();
            }
            else if(StrongView(viewer).checkItemIsEnough(startStrong))
            {
               StrongView(viewer).addBtnTop(true);
               proxy.strongAll(itemVo);
            }
            else
            {
               this.strongCancel();
            }
         }
      }
      
      private function strongCancel() : void
      {
         this.isStrongAll = false;
         StrongView(viewer).addBtnTop(false);
      }
      
      public function startStrong() : void
      {
         proxy.strong(itemVo);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_STRONG_MEDIATOR","STRONG_COMPLETE","INPUT_ERROR_CANCEL","UPDATE_SHOP","scene.itemHandler.propExchange"];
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
               this.strongCancel();
               break;
            case "UPDATE_SHOP":
            case "scene.itemHandler.propExchange":
               viewer.buyCallBack();
         }
      }
      
      private function addCancelBtn() : void
      {
         if(viewer.parent)
         {
            viewer.stage.addChild(StrongView(viewer).btnCancel);
         }
      }
   }
}

