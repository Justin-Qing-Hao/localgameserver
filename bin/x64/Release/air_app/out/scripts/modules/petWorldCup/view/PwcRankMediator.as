package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PwcRankMediator extends EventMediator
   {
      
      private var viewer:PwcRankView = new PwcRankView();
      
      private var proxy:PetWorldCupProxy;
      
      public function PwcRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWorldCupProxy") as PetWorldCupProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnFind")
         {
            proxy.getRank({"id":viewer.currentPage});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PWC_RANK","UPDATE_RANK_DATA","CLOSE_PWC_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_PWC_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_PWC_RANK":
               container.addChild(viewer);
               proxy.getRank({"id":PwcManager.getIns().getCurrRankIndex()});
               break;
            case "UPDATE_RANK_DATA":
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

