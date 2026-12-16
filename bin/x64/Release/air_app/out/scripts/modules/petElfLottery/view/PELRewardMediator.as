package modules.petElfLottery.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petElfLottery.model.PELProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PELRewardMediator extends EventMediator
   {
      
      private var viewer:PELRewardView = new PELRewardView();
      
      private var proxy:PELProxy;
      
      public function PELRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PELProxy") as PELProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btnSure":
               if(!viewer.reward)
               {
                  return;
               }
               proxy.selectReward(viewer.reward);
            default:
               viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PEL_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PEL_REWARD" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

