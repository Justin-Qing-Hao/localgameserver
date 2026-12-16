package modules.secretSkill
{
   import controllers.ClickRoleHead;
   import modules.BasicMediator;
   import modules.secretSkill.model.SecretSkillProxy;
   import modules.secretSkill.view.SecretSkillClearView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SecretSkillMediator extends BasicMediator
   {
      
      private var viewer:SecretSkillModule;
      
      private var clearView:SecretSkillClearView;
      
      private var proxy:SecretSkillProxy;
      
      public function SecretSkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SecretSkillModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
         clearView = new SecretSkillClearView(param1);
         clearView.newAddEventListener("event-click",onSendMessage2);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         getTopLayer().addChild(viewer);
      }
      
      public function getTopLayer() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("topLayer");
         return _loc1_.getViewComponent();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            if(param1.data.isClear)
            {
               viewer.addChild(clearView);
               clearView.setData(param1.data);
            }
            else
            {
               proxy.upgrade(param1.data);
            }
         }
         else
         {
            proxy.equip(param1.data);
         }
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["index"] = ClickRoleHead.index;
         proxy.reset(_loc2_);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SecretSkillProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnGo")
         {
            proxy.openModule("game45",null,true);
            proxy.closeModule("skill");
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
            if(viewer.parent)
            {
               viewer.update();
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SecretSkillProxy");
      }
   }
}

