package modules.chapterRole.view
{
   import com.ywxgame.models.manager.SeverStoreManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRSkillSetMediator extends EventMediator
   {
      
      private var viewer:CRSkillSetView = new CRSkillSetView();
      
      private var proxy:CRoleProxy;
      
      public function CRSkillSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"key":SeverStoreManager.getIns().getKeyComplete("setKeyboard")};
         _loc2_.value = param1.data;
         proxy.setKeyBoardSave({"keyboard":_loc2_});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CSKILLSET","RESET_SKILL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CSKILLSET":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "RESET_SKILL":
               viewer.resetSkill();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

