package modules.title.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.title.model.TitleProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TitleShowMediator extends EventMediator
   {
      
      private var viewer:TitleShowView = new TitleShowView();
      
      private var bagType:int;
      
      private var proxy:TitleProxy;
      
      public function TitleShowMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("TitleProxy") as TitleProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(viewer.isDo)
         {
            switch(param1.dataType)
            {
               case "TITLE_ACTIVITE":
                  if(Unify.hasCdTime("cd",2,"请勿频繁操作"))
                  {
                     return;
                  }
                  proxy.activeTitle(param1.data);
                  break;
               case "CMD_PUT_ON_ITEM":
                  proxy.equipPutOn({
                     "itemVo":viewer.titleItemVo,
                     "index":ClickRoleHead.index
                  });
                  break;
               case "CMD_PUT_DOWN_ITEM":
                  proxy.equipPutDown({
                     "itemVo":viewer.titleItemVo,
                     "index":ClickRoleHead.index
                  });
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SHOW_TITLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("SHOW_TITLE" === _loc2_)
         {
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

