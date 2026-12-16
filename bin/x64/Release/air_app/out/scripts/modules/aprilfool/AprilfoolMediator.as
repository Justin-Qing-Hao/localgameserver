package modules.aprilfool
{
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.aprilfool.model.AprilfoolProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AprilfoolMediator extends BasicMediator
   {
      
      private var viewer:AprilfoolModule;
      
      private var proxy:AprilfoolProxy;
      
      public function AprilfoolMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as AprilfoolModule;
         proxy = new AprilfoolProxy();
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var i:int;
         var tips:String;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         switch(btnName)
         {
            case "btn_0":
            case "btn_1":
            case "btn_2":
               i = int(btnName.split("_")[1]);
               proxy.getReward({"i":i});
               break;
            case "btn_get":
               proxy.getItem({"welfareId":1});
               break;
            case "btn_talk":
               viewer.talk();
               break;
            case "btn_add":
               viewer.buy();
               break;
            case "btn_reset":
               tips = ItemVoManager.getIns().getTipIdAndReplace(363,"num",CommonConfig.aprilFoolaTicket);
               viewer.againSure(0,tips).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.getReset({});
                  };
               })();
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "scene.activityHandler.getAprilFoolInfo":
               viewer.updateInfo(param1.getBody());
               break;
            case "scene.activityHandler.getAprilFoolReward":
               viewer.updateReward(param1.getBody());
               break;
            case "scene.activityHandler.getWelfare":
               viewer.updateItem();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("scene.activityHandler.getAprilFoolInfo","scene.activityHandler.getAprilFoolReward","scene.activityHandler.getWelfare");
      }
      
      override public function onRemove() : void
      {
         proxy = null;
         super.onRemove();
      }
   }
}

