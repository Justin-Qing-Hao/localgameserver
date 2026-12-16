package modules.skill.view
{
   import com.wdcgame.engine.model.RoleConfigVO;
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.skill.model.SkillChangeProxy;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UpgradeJob2Mediator extends EventMediator
   {
      
      private var viewer:UpgradeJob2View = new UpgradeJob2View();
      
      private var bagType:int;
      
      private var proxy:SkillChangeProxy;
      
      public function UpgradeJob2Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SkillChangeProxy") as SkillChangeProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnSumbit")
         {
            onSendMessage();
         }
      }
      
      private function onSendMessage() : void
      {
         var targetId:int;
         var vo:RoleConfigVO;
         var tip:String;
         if(GameData.playerPos != "battle")
         {
            targetId = viewer.targetId;
            vo = ItemVoManager.getIns().getRoleVo(targetId);
            tip = ItemVoManager.getIns().getTipsContentById(180) + vo.name + "？";
            CreateComponent.createWarnBar(tip).backFunction = (function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  proxy.changeJob({
                     "targetId":targetId,
                     "index":ClickRoleHead.index
                  });
               };
            })();
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,181);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_CHANGE_JOB","OPEN_UPGRADE_JOB2","RESET_DATA","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ROLE_HEAD":
            case "UPDATE_CHANGE_JOB":
               viewer.removeFromParent();
               break;
            case "OPEN_UPGRADE_JOB2":
               container.addChild(viewer);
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

