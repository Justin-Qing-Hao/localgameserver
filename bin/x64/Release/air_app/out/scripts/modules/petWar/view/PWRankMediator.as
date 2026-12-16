package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.jobRank.view.JobRankListMediator;
   import modules.petWar.model.PetWarProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWRankMediator extends JobRankListMediator
   {
      
      private var proxy:PetWarProxy;
      
      public function PWRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function initViewer() : void
      {
         viewer = new PWRankView();
      }
      
      override protected function initProxy() : void
      {
         proxy = facade.retrieveProxy("PetWarProxy") as PetWarProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnFind")
         {
            PWRankView(viewer).removeMcPage();
            request({"page":1});
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         request(param1.data);
      }
      
      protected function request(param1:Object) : void
      {
         param1["index"] = PWRankView(viewer).currentPage;
         param1["type"] = 1;
         proxy.getRank(param1);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         proxy.getMyInfo({});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK","RANK_UPDATE","UPDATE_MY","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_RANK":
               container.addChild(viewer);
               viewer.setTypePage({
                  "page":1,
                  "type":1
               });
               break;
            case "UPDATE_MY":
               PWRankView(viewer).setMyRank(param1.getBody());
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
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

