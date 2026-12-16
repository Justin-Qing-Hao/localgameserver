package modules.arena.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaRankMediator extends EventMediator
   {
      
      protected var viewer:ArenaRankView;
      
      protected var proxy:ArenaProxy;
      
      protected var isChangeTime:Boolean;
      
      public function ArenaRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initView();
         super(param1,viewer,param3);
         this.initViewBack(param2);
      }
      
      override protected function initView() : void
      {
         viewer = new ArenaRankView();
      }
      
      override protected function initViewBack(param1:Object) : void
      {
         container = param1 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         request(proxy.index,0);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnFind")
         {
            request(viewer.currentPage,0);
            isChangeTime = true;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         request(viewer.currentPage,int(param1.data));
         isChangeTime = false;
      }
      
      protected function request(param1:int, param2:int) : void
      {
         proxy.getRank({
            "index":param1,
            "page":param2
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_RANK","CLOSE_VIEW","UPDATE_ARENA_DATA","REMOVE_DATA","UPDATE_ARENA_MYINFO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ARENA_DATA":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ARENA_RANK":
               container.addChild(viewer);
               viewer.checkData();
               break;
            case "REMOVE_DATA":
               viewer.removeData();
               break;
            case "UPDATE_ARENA_MYINFO":
               viewer.totalPage = proxy.index;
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

