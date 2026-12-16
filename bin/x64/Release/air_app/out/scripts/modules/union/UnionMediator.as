package modules.union
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.union.model.UnionProxy;
   import modules.union.view.UnionCreateMediator;
   import modules.union.view.UnionDevoteMediator;
   import modules.union.view.UnionListMediator;
   import modules.union.view.UnionReDevoteMediator;
   import modules.union.view.UnionWelfareMediator;
   import modules.union.view.myUnion.MyUnionMediator;
   import modules.union.view.myUnion.UnionApplyMediator;
   import modules.union.view.myUnion.UnionBlacklistMediator;
   import modules.union.view.myUnion.UnionInfoMediator;
   import modules.union.view.myUnion.UnionLogMediator;
   import modules.union.view.myUnion.UnionMemberMediator;
   import modules.union.view.myUnion.UnionWarehouseMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionMediator extends BasicMediator
   {
      
      private var viewer:UnionModule;
      
      private var proxy:UnionProxy;
      
      public function UnionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as UnionModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new UnionProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MyUnionMediator("MY_UNION_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionApplyMediator("UNION_APPLY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionInfoMediator("UNION_INFO_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionLogMediator("UNION_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionMemberMediator("UNION_MEMBER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionCreateMediator("UNION_CREATE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionListMediator("UNION_LIST_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionDevoteMediator("UNION_DEVOTE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionReDevoteMediator("UNION_REDEVOTE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionWelfareMediator("UNION_WELFARE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionWarehouseMediator("UNION_WAREHOUSE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnionBlacklistMediator("UNION_BLACKLIST_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_addUnion":
               facade.sendNotification("OPEN_UNION_LIST_MEDIATOR");
               break;
            case "btn_list":
               facade.sendNotification("OPEN_UNION_LIST_MEDIATOR");
               break;
            case "btn_create":
               facade.sendNotification("OPEN_UNION_CREATE_MEDIATOR");
               break;
            case "btn_myUnion":
               facade.sendNotification("OPEN_MY_UNION_MEDIATOR");
         }
         viewer.hideNpcTalk();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var value:Object = param1;
         super.setInitData(value);
         if(initData.localData)
         {
            if(initData.localData == "myUnion")
            {
               facade.sendNotification("OPEN_MY_UNION_MEDIATOR");
               viewer.hideNpcTalk();
            }
            else if(initData.localData == "devote")
            {
               facade.sendNotification("OPEN_MY_UNION_MEDIATOR");
               viewer.hideNpcTalk();
               setTimeout((function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     facade.sendNotification("OPEN_UNION_DEVOTE_MEDIATOR");
                  };
               })(),200);
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_UNION" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_UNION"];
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("UnionProxy");
         facade.removeMediator("MY_UNION_MEDIATOR");
         facade.removeMediator("UNION_LIST_MEDIATOR");
         facade.removeMediator("UNION_CREATE_MEDIATOR");
         facade.removeMediator("UNION_MEMBER_MEDIATOR");
         facade.removeMediator("UNION_APPLY_MEDIATOR");
         facade.removeMediator("UNION_INFO_MEDIATOR");
         facade.removeMediator("UNION_LOG_MEDIATOR");
         facade.removeMediator("UNION_DEVOTE_MEDIATOR");
         facade.removeMediator("UNION_REDEVOTE_MEDIATOR");
         facade.removeMediator("UNION_WELFARE_MEDIATOR");
         facade.removeMediator("UNION_WAREHOUSE_MEDIATOR");
         facade.removeMediator("UNION_BLACKLIST_MEDIATOR");
         UnionManager.getIns().removeAll();
      }
   }
}

