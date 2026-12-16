package modules.antiAddiction
{
   import models.GameData;
   import modules.BasicMediator;
   import modules.antiAddiction.model.AAProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AntiAddictionMediator extends BasicMediator
   {
      
      private var viewer:AntiAddictionModule;
      
      private var proxy:AAProxy;
      
      public function AntiAddictionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as AntiAddictionModule;
         viewer.newAddEventListener("event-click",this.onClick);
         proxy = new AAProxy();
         facade.registerProxy(proxy);
         this.initRequest();
      }
      
      protected function initRequest() : void
      {
         viewer.initView("RewardPanel");
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.dataType == "over")
         {
            this.removeMySelf();
         }
         else if(param1.dataType == "complete")
         {
            proxy.sumbitData(param1.data);
         }
         else if(param1.dataType == "add")
         {
            proxy.getReward({"activeId":54});
         }
      }
      
      protected function sendStatistics(param1:int) : void
      {
         proxy.statistics({
            "uid":GameData.uid,
            "gameId":"100051601",
            "a":param1
         });
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("COMPLETE_SUMBIT");
         nameList.push("COMPLETE_STATUS");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "COMPLETE_SUMBIT":
               viewer.updateView(_loc2_);
               this.sendStatistics(10002);
               break;
            case "COMPLETE_STATUS":
               viewer.visible = true;
               if(_loc2_.cert == 1)
               {
                  viewer.initView("RewardPanel");
               }
               else
               {
                  viewer.initView("HomePanel");
               }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("AAProxy");
      }
   }
}

