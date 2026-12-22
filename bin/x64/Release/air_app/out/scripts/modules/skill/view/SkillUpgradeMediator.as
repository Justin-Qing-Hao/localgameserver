package modules.skill.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.constants.Const;
   import modules.EventMediator;
   import modules.skill.model.SkillChangeProxy;
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SkillUpgradeMediator extends EventMediator
   {
      
      private var viewer:SkillUpgradeView = new SkillUpgradeView();
      
      private var proxy:SkillChangeProxy;
      
      private var timeId:Number;
      
      private var cancelButton:CancelButtonView;
      
      public function SkillUpgradeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SkillChangeProxy") as SkillChangeProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener(Const.CANCEL_BATCH,onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         clearTimeout(timeId);
         cancelButton.removeFromParent();
         proxy.setIsMoreUpgrade(false);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
            clearTimeout(timeId);
            facade.sendNotification(Const.NEXT_GUIDE);
         }
         else
         {
            startSend();
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.learnUpgrade(viewer.param);
      }
      
      private function startSend() : void
      {
         var _loc1_:IMediator = null;
         if(viewer.parent)
         {
            proxy.moreUpgrade(viewer.param);
            if(cancelButton.parent == null)
            {
               _loc1_ = facade.retrieveMediator("topLayer");
               _loc1_.getViewComponent().addChild(cancelButton);
               cancelButton.setPosition(viewer.btnPos);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_SKILL_UPGRADE_MEDIATOR",Const.CANCEL_BATCH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
                  if(proxy.getIsMoreUpgrade())
                  {
                     if(viewer.canContinueUpgrade)
                     {
                        timeId = setTimeout(startSend,500);
                     }
                     else
                     {
                        onCancel();
                     }
                  }
                  if(viewer.isShowArrow)
                  {
                     _loc2_ = {
                        "parent":viewer.parent,
                        "rotation":180,
                        "x":795,
                        "y":60
                     };
                     facade.sendNotification("CMD_ARROW_NEXT",_loc2_);
                  }
               }
               break;
            case "OPEN_SKILL_UPGRADE_MEDIATOR":
               viewer.setData(param1.getBody());
               container.addChild(viewer);
               break;
            case Const.CANCEL_BATCH:
               this.onCancel();
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer)
         {
            viewer.dispose();
            cancelButton.removeFromParent(true);
            viewer = null;
            container = null;
            cancelButton = null;
         }
         super.onRemove();
      }
   }
}

