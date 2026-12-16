package modules.arena.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaHomeMediator extends EventMediator
   {
      
      protected var viewer:ArenaHomeView;
      
      protected var proxy:ArenaProxy;
      
      public function ArenaHomeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initView();
         super(param1,viewer,param3);
         this.initViewBack(param2);
      }
      
      override protected function initView() : void
      {
         viewer = new ArenaHomeView();
      }
      
      override protected function initViewBack(param1:Object) : void
      {
         container = param1 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("start",onStart);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var array:Array;
         var tips:String;
         var e:MoonEvent = param1;
         var data:Object = e.data;
         if(data.rid == Unify.rid)
         {
            viewer.alert(0,"不可以挑战自己");
            return;
         }
         viewer.addCover(2);
         if(!viewer.isCanFind)
         {
            data["myIndex"] = 0;
            if(viewer.getModuleName() == "arenaPet")
            {
               proxy.startFight(data);
               return;
            }
            if(UserModelManager.getIns().playerUserVo2 == null)
            {
               proxy.startFight(data);
            }
            else
            {
               facade.sendNotification("CMD_SELECT_PLAYER",{
                  "backFun":proxy.startFight,
                  "param":data
               },"ARENA_HOME_MEDIATOR");
            }
         }
         else
         {
            array = [String(ArenaProxy.challengeVo.challengeAgainTicket),Unify.getMoneyName(viewer.getModuleName() == "arena" ? "arenaMoney" : "petArenaMoney",false)];
            tips = ItemVoManager.getIns().getTipIdAndReplaces(288,"num",array);
            viewer.againSure(0,tips).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  startFightTicket(data);
               };
            })();
         }
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         viewer.addCover(1);
         proxy.sweep({"targetId":_loc2_.rid});
      }
      
      protected function startFightTicket(param1:Object) : void
      {
         param1["myIndex"] = 0;
         if(viewer.getModuleName() == "arenaPet")
         {
            proxy.startFightTicket(param1);
            return;
         }
         if(UserModelManager.getIns().playerUserVo2 == null)
         {
            proxy.startFightTicket(param1);
         }
         else
         {
            facade.sendNotification("CMD_SELECT_PLAYER",{
               "backFun":proxy.startFightTicket,
               "param":param1
            },"ARENA_HOME_MEDIATOR");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnFind")
         {
            if(viewer.isCanFind)
            {
               facade.sendNotification("OPEN_ARENA_FIND");
            }
            else
            {
               viewer.alert(0,"请先用完挑战次数再找回");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_HOME","CLOSE_VIEW","UPDATE_ARENA_DATA","UPDATE_FIND_NUMBER","UPDATE_SWEEP"];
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
            case "UPDATE_FIND_NUMBER":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ARENA_HOME":
               container.addChild(viewer);
               break;
            case "UPDATE_SWEEP":
               viewer.update();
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

