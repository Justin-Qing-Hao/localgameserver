package modules.petHorse.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHMainSkillUpMediator extends PHAbagMediator
   {
      
      private var isAuto:Boolean;
      
      private var cancelButton:CancelButtonView;
      
      private var timeId:Number;
      
      public function PHMainSkillUpMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHMainSkillUpView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener(Const.CANCEL_BATCH,onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         clearTimeout(timeId);
         isAuto = false;
         cancelButton.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         this.isAuto = false;
         if(param1 == "btn_update")
         {
            this.upgradeMainSkill();
         }
         else if(param1 == "btn_moreUpdate")
         {
            this.isAuto = true;
            this.upgradeMainSkill();
         }
         else if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      private function failCb(param1:Object) : void
      {
         if(param1.code == 500)
         {
            onCancel();
         }
      }
      
      protected function upgradeMainSkill() : void
      {
         if(PHMainSkillUpView(viewer).hasCan)
         {
            proxy.upgradeMainSkill(viewer.getParam(),failCb);
         }
         else
         {
            onCancel();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_MAIN_SKILL_UP_MEDIATOR");
         list.push("UPDATE_MAIN_SKILL");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PH_MAIN_SKILL_UP_MEDIATOR":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_MAIN_SKILL":
               PHMainSkillUpView(viewer).updateData(param1.getBody());
               if(this.isAuto)
               {
                  timeId = setTimeout(this.upgradeMainSkill,400);
                  cancelButton.setPositionByObject(viewer.getBtn("btn_moreUpdate"));
                  GameData.stage.addChild(cancelButton);
               }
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

