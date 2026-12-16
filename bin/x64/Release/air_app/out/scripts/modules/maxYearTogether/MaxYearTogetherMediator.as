package modules.maxYearTogether
{
   import com.ywxgame.models.manager.MaxYearManager;
   import modules.BasicMediator;
   import modules.maxYearTogether.model.MaxYTProxy;
   import modules.maxYearTogether.view.MaxYTBailongMediator;
   import modules.maxYearTogether.view.MaxYTJiziMediator;
   import modules.maxYearTogether.view.MaxYTPixiuMediator;
   import modules.maxYearTogether.view.MaxYTShopMediator;
   import modules.maxYearTogether.view.MaxYTWangwangMediator;
   import modules.maxYearTogether.view.MaxYTYutuMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYearTogetherMediator extends BasicMediator
   {
      
      private var viewer:MaxYearTogetherModule;
      
      public function MaxYearTogetherMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MaxYearTogetherModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_WANGWANG");
               break;
            case 1:
               facade.sendNotification("OPEN_BAILONG");
               break;
            case 2:
               facade.sendNotification("OPEN_YUTU");
               break;
            case 3:
               facade.sendNotification("OPEN_PIXIU");
               break;
            case 4:
               facade.sendNotification("OPEN_JIZI");
               break;
            case 5:
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         var _loc1_:Object = this.viewComponent.container;
         facade.registerProxy(new MaxYTProxy());
         facade.registerMediator(new MaxYTWangwangMediator("MED_WANGWANG",_loc1_,moduleName));
         facade.registerMediator(new MaxYTBailongMediator("MED_BAILONG",_loc1_,moduleName));
         facade.registerMediator(new MaxYTYutuMediator("MED_YUTU",_loc1_,moduleName));
         facade.registerMediator(new MaxYTPixiuMediator("MED_PIXIU",_loc1_,moduleName));
         facade.registerMediator(new MaxYTJiziMediator("MED_JIZI",_loc1_,moduleName));
         facade.registerMediator(new MaxYTShopMediator("MED_SHOP",_loc1_,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnShop")
         {
            Unify.openModule("shop",7);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.updateRedPoint();
         }
      }
      
      override public function onRemove() : void
      {
         MaxYearManager.getIns().clear();
         facade.removeProxy("MaxYTProxy");
         facade.removeMediator("MED_WANGWANG");
         facade.removeMediator("MED_BAILONG");
         facade.removeMediator("MED_YUTU");
         facade.removeMediator("MED_PIXIU");
         facade.removeMediator("MED_JIZI");
         facade.removeMediator("MED_SHOP");
      }
   }
}

