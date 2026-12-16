package modules.chapterRole.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import models.managers.ChapterRoleManager;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRoleMediator extends EventMediator
   {
      
      private var viewer:CRoleView = new CRoleView();
      
      private var proxy:CRoleProxy;
      
      public function CRoleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SKILL_UPGRADE_MEDIATOR",param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var name:String;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btnSkillset")
         {
            viewer.removeFromParent();
            facade.sendNotification("OPEN_CSKILLSET");
         }
         else if(btnName == "btnSkillReset")
         {
            name = Unify.vo(ChapterRoleManager.getIns().helperVo.resetSkillItemId).name;
            proxy.againSure(0,Unify.tip(1054,name)).backFunction = function():void
            {
               proxy.resetSkill({});
            };
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CROLE","UPDATE_ITEM","RESET_SKILL",Const.NF_beforeTweenClose];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CROLE":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_ITEM":
               viewer.parent && viewer.updateSkill();
               break;
            case "RESET_SKILL":
               viewer.updateSkill();
               break;
            case Const.NF_beforeTweenClose:
               if(param1.getBody().assetName == "chapterRole")
               {
                  viewer.removeRole();
               }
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

