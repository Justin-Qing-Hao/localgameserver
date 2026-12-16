package modules.fairy
{
   import controllers.ClickRoleHead;
   import flash.display.DisplayObject;
   import models.GameData;
   import models.constants.Const;
   import modules.BasicMediator;
   import modules.fairy.model.FairyProxy;
   import modules.fairy.view.FairyAttribuleMediator;
   import modules.fairy.view.FairyEvolveMediator;
   import modules.fairy.view.FairyHaloMediator;
   import modules.fairy.view.FairyTrainMediator;
   import modules.fairySend.model.FSendManager;
   import modules.utils.CancelButtonView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairyMediator extends BasicMediator
   {
      
      private var viewer:FairyModule;
      
      private var proxy:FairyProxy;
      
      private var cancelButton:CancelButtonView;
      
      private var isBatch:int = 0;
      
      public function FairyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FairyModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("remove",onSendMessage);
         viewer.newAddEventListener("UPDATE_SELECT",onSendMessage);
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener(Const.CANCEL_BATCH,onCancel);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         cancelButton.changeSkin(viewer.cancelMc);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         isBatch = 0;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:DisplayObject = null;
         if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_VIEW");
            if(param1.data == 0)
            {
               facade.sendNotification("OPEN_FAIRY_ATTR");
            }
            else if(param1.data == 1)
            {
               facade.sendNotification("OPEN_FAIRY_HALO");
            }
         }
         else if(param1.type == "event-click")
         {
            _loc2_ = param1.data;
            _loc2_["index"] = ClickRoleHead.index;
            switch(param1.dataType)
            {
               case 1:
                  proxy.activite(_loc2_);
                  break;
               case 2:
                  isBatch = _loc2_.feedId;
                  if(isBatch > 0)
                  {
                     _loc3_ = isBatch == viewer.propId ? viewer.btnUpgrade2 : viewer.btnUpgrade1;
                     cancelButton.setPositionByObject(_loc3_);
                     GameData.stage.addChild(cancelButton);
                  }
                  proxy.upgrade(_loc2_);
                  break;
               case 3:
                  facade.sendNotification("OPEN_FAIRY_EVOLVE",_loc2_);
                  break;
               case 4:
                  proxy.equipPutOn(_loc2_);
                  break;
               case 5:
                  proxy.equipPutDown(_loc2_);
            }
         }
         else if(param1.type == "UPDATE_SELECT")
         {
            facade.sendNotification(param1.type,param1.data);
         }
         else if(param1.type == "remove")
         {
            this.onCancel();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new FairyProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new FairyAttribuleMediator("FAIRY_ATTR_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FairyHaloMediator("FAIRY_HALO_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FairyEvolveMediator("FAIRY_EVOLVE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FairyTrainMediator("FAIRY_TRAIN_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_FAIRY_ATTR");
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 === "btn_fairySend")
         {
            FSendManager.getIns().index = ClickRoleHead.index;
            proxy.openModule("fairySend",false,true);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_FAIRY");
         nameList.push("UPDATE_HALO");
         nameList.push(Const.CMD_CHANGE_EQUIPMENT);
         nameList.push("UPDATE_ROLE_HEAD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_FAIRY":
               viewer.update({});
               if(isBatch > 0)
               {
                  if(isBatch != viewer.propId && viewer.isUpgardeMore)
                  {
                     proxy.upgrade(viewer.paramMore);
                  }
                  else if(isBatch == viewer.propId && viewer.isUpgardeMore2)
                  {
                     proxy.upgrade(viewer.paramMore2);
                  }
                  else
                  {
                     this.onCancel();
                  }
               }
               break;
            case Const.CMD_CHANGE_EQUIPMENT:
               viewer.putOnDown();
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateSelect();
               break;
            case "UPDATE_HALO":
               viewer.updateMark();
         }
      }
      
      override public function onRemove() : void
      {
         if(cancelButton)
         {
            cancelButton.removeFromParent(true);
            cancelButton = null;
         }
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("remove",onSendMessage);
         viewer.newRemoveEventListener("UPDATE_SELECT",onSendMessage);
         facade.removeProxy("FairyProxy");
         facade.removeMediator("FAIRY_ATTR_MEDIATOR");
         facade.removeMediator("FAIRY_HALO_MEDIATOR");
         facade.removeMediator("FAIRY_EVOLVE_MEDIATOR");
         facade.removeMediator("FAIRY_TRAIN_MEDIATOR");
      }
   }
}

