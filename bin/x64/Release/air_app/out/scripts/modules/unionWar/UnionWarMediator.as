package modules.unionWar
{
   import com.ywxgame.models.manager.UnionManager;
   import modules.BasicMediator;
   import modules.union.model.UnionProxy;
   import modules.unionWar.model.UnionWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionWarMediator extends BasicMediator
   {
      
      private var viewer:UnionWarModule;
      
      private var proxy:UnionWarProxy;
      
      public function UnionWarMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as UnionWarModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new UnionWarProxy();
         facade.registerProxy(proxy);
         if(!UnionManager.getIns().unionWarVo)
         {
            testData();
         }
      }
      
      protected function testData() : void
      {
         var _loc1_:UnionProxy = new UnionProxy();
         _loc1_.getUnionInfo({"leagueId":UnionManager.getIns().myUnionId});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_yz":
               proxy.apply({});
               break;
            case "btn_jxts":
            case "btn_tstp":
            case "btn_rmcm":
            case "btn_lyb":
               break;
            case "btn_js":
               facade.sendNotification("OPEN_UW_JIANSHE");
               break;
            case "btn_ts":
               facade.sendNotification("OPEN_UW_TANSUO");
               break;
            case "btn_zb":
               facade.sendNotification("OPEN_UW_BATTLEELOG");
               break;
            case "btn_qyzg":
               facade.sendNotification("MED_UW_BATTLEEPLAY");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("GET_UNION_INFO");
         nameList.push("UPDATE_APPLY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "GET_UNION_INFO":
            case "UPDATE_APPLY":
               break;
            default:
               return;
         }
         viewer.initData();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("UnionFightProxy");
         facade.removeMediator("MED_UW_BATTLEEPLAY");
         facade.removeMediator("MED_UW_BATTLEELOG");
         facade.removeMediator("MED_UW_JIANSHE");
         facade.removeMediator("MED_UW_TANSUO");
      }
   }
}

