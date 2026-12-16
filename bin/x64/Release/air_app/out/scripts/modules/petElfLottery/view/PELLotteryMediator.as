package modules.petElfLottery.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.petElfLottery.model.PELProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PELLotteryMediator extends EventMediator
   {
      
      private var viewer:PELLotteryView = new PELLotteryView();
      
      private var proxy:PELProxy;
      
      public function PELLotteryMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PELProxy") as PELProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         switch(btnName)
         {
            case "btn_close":
               facade.sendNotification("CMD_CLOSE_MODULE",null,"petElfLottery");
               break;
            case "btnShop":
               proxy.openShop(35);
               break;
            case "btnBag":
               proxy.openModule("backpack");
               break;
            case "btnReward":
               facade.sendNotification("OPEN_PEL_REWARD",viewer.pvo);
               break;
            case "btnSelect":
               facade.sendNotification("OPEN_PEL_SELECT");
               break;
            case "btnSubmit":
               if(viewer.hasItem)
               {
                  viewer.playEffect();
                  setTimeout(function():void
                  {
                     proxy.getReward({"id":viewer.pvo.id});
                  },1000);
               }
               break;
            case "btnBatch":
               if(viewer.freeNumber)
               {
                  viewer.alert(0,"请先使用免费聚灵");
                  return;
               }
               facade.sendNotification("OPEN_BATCH_MEDIATOR",viewer.pvo);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PEL_LOTTERY","SELECT_REWARD","GET_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PEL_LOTTERY":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               viewer.playBg();
               break;
            case "SELECT_REWARD":
               viewer.updateReward();
               break;
            case "GET_REWARD":
               viewer.updateNum();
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

