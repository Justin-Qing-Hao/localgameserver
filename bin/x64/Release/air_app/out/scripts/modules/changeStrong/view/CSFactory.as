package modules.changeStrong.view
{
   import com.wdcgame.utils.Singleton;
   import modules.changeStrong.utils.CSExpManager;
   
   public class CSFactory extends Singleton
   {
      
      private var view:ACSBasicView;
      
      public function CSFactory()
      {
         super();
      }
      
      public static function getIns() : CSFactory
      {
         return Singleton.getIns(CSFactory);
      }
      
      public function create(param1:String) : ACSBasicView
      {
         switch(param1)
         {
            case "equip":
               view = new CSEquipView();
               break;
            case "fabao":
               view = new CSFabaoView();
               break;
            case "wing":
               view = new CSWingView();
               break;
            case "fairy":
               view = new CSFairyView();
               break;
            case "fashion":
               view = new CSFashionView();
               break;
            case "heart":
               view = new CSHeartView();
               break;
            case "zhenfa":
               view = new CSZhenfaView();
               break;
            case "halo":
               view = new CSHaloView();
         }
         CSExpManager.getIns().type = param1;
         return view;
      }
   }
}

